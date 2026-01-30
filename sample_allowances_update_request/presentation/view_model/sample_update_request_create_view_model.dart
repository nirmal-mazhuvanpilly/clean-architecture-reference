import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/data/mappers/sample_request_mapper/sample_request_form_update_mapper.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/dependencies/sample_update_request_create_di_provider.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_delete_attachment_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_delete_dependent_view_model.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_update_request_create_view_model.g.dart';

/// A function type for updating a specific field in a form state.
///
/// Takes the current [SampleRequestUpdateFormStates] and a value of type [T],
/// returns a new form state with the field updated.
typedef CopyWithField<T> =
    SampleRequestUpdateFormStates Function(
      SampleRequestUpdateFormStates item,
      T value,
    );

/// A function type for clearing a specific error from the form errors.
///
/// Takes the current [SampleRequestUpdateFormErrors] and returns
/// a new errors object with the specific error cleared.
typedef ClearError =
    SampleRequestUpdateFormErrors? Function(
      SampleRequestUpdateFormErrors? errors,
    );

/// ViewModel for managing the Sample Allowances Update Request flow.
///
/// This ViewModel handles:
/// - **Form Management**: Adding, removing, and updating dependent forms
/// - **Validation**: Validating all forms before submission
/// - **API Operations**: Fetching academic years, dependents, and submitting updates
/// - **State Tracking**: Tracking form changes via hash snapshots
///
/// ## Architecture
///
/// The ViewModel delegates business logic to injected services:
/// - [UpdateFormService] - Form CRUD operations and mapping
/// - [FormValidationService] - Form validation logic
/// - [FormHashTrackerService] - Dirty state tracking
/// - [AttachmentFileService] - File handling for attachments
///
/// ## Usage
///
/// ```dart
/// final viewModel = ref.watch(sampleRequestUpdateViewModelProvider.notifier);
///
/// See also:
/// - [SampleRequestUpdateState] for the state model
/// - [SampleUpdateRequestCreateDI] for dependency injection
@riverpod
class SampleRequestUpdateViewModel
    extends _$SampleRequestUpdateViewModel {
  /// Dependency injection container providing access to services and use cases.
  late final SampleUpdateRequestCreateDI di = ref.read(
    sampleUpdateRequestCreateDIProvider,
  );

  @override
  SampleRequestUpdateState build() {
    return SampleRequestUpdateState.initial();
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // GETTERS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Returns `true` if any form has been modified since the last save.
  ///
  /// Use this to show UI changes before submitting the form.
  bool get isFormUnchanged => di.formHashTrackerService.isDirty;

  // ═══════════════════════════════════════════════════════════════════════════
  // FORM MANAGEMENT
  // ═══════════════════════════════════════════════════════════════════════════

  /// Extracts the list of available dependents from the current state.
  ///
  /// Returns `null` if dependents data hasn't been loaded or is in error state.
  List<DependentsNameEntity>? _extractDependents() {
    return state.getDependentsNameData.maybeWhen(
      success: (data) => (data.$1 ?? [])
          .whereType<DependentsNameEntity>()
          .toList(),
      orElse: () => null,
    );
  }

  /// Adds a new empty dependent form to the request.
  ///
  /// This method performs the following steps:
  /// 1. Validates that an academic year is selected
  /// 2. Fetches dependents data if not already loaded
  /// 3. Checks if the maximum number of forms has been reached
  /// 4. Validates all existing forms before adding a new one
  /// 5. Adds a new empty form using [UpdateFormService]
  ///
  /// ## Parameters
  /// - [onError]: Callback invoked when an error occurs. Provides flags for:
  ///   - `isLimitExceeded`: Maximum dependent forms reached
  ///   - `pleaseChooseAcademicYear`: No academic year selected
  Future<void> addForm({
    void Function({bool? isLimitExceeded, bool? pleaseChooseAcademicYear})?
    onError,
  }) async {
    // Step 1: Validate academic year selection
    if (state.academicYear == null) {
      onError?.call(pleaseChooseAcademicYear: true);
      return;
    }

    // Step 2: Fetch dependents if not loaded
    var dependents = _extractDependents();

    if (dependents == null || dependents.isEmpty) {
      if (state.requestId != null) {
        await updateAcademicYearByAPI();
      }
      await getDependentsNameData(state.academicYear?.academicYear ?? '');
      dependents = _extractDependents();
    }

    // Stop if no dependents available
    if (dependents == null || dependents.isEmpty) return;

    // Step 3: Check maximum limit
    final lengthOfDependentsIsFromAPI = state.formsById.values
        .where((form) => form.isFromAPI)
        .length;

    if (state.formIds.isNotEmpty &&
        (state.formIds.length - lengthOfDependentsIsFromAPI) >=
            dependents.length) {
      onError?.call(isLimitExceeded: true);
      return;
    }

    // Step 4: Validate existing forms
    final validated = di.formValidationService.validateAll(state);
    final isValid = di.formValidationService.isValidAfterValidation(state, validated);

    state = state.copyWith(formsById: validated);

    if (!isValid) {
      onError?.call();
      return;
    }

    // Step 5: Add new form
    state = di.formService.addNewForm(state);
  }

  /// Removes a dependent form from the request.
  ///
  /// Also updates the hash tracker snapshot to reflect the change.
  ///
  /// ## Parameters
  /// - [formId]: The unique identifier of the form to remove
  void removeForm(String formId) {
    state = di.formService.removeForm(state, formId);
    di.formHashTrackerService.captureInitialSnapshot(state.formsById);
  }

  /// Updates the selected academic year.
  ///
  /// When the academic year changes:
  /// - Clears the dependents data (will be re-fetched)
  /// - Clears all form data
  ///
  /// Does nothing if the new value is the same as the current value.
  ///
  /// ## Parameters
  /// - [value]: The new academic year entity, or `null` to clear
  void updateAcademicYear({required AcademicYearEntity? value}) {
    if (state.academicYear?.academicYear == value?.academicYear) {
      return;
    }
    state = state.copyWith(
      academicYear: value,
      getDependentsNameData: const SampleRequestUpdateApiStatus.success(
        (null, null),
      ),
    );
    clearAllForms();
  }

  /// Updates a specific field in a form.
  ///
  /// This is a generic method that can update any field in a form state.
  /// It also clears the associated error and updates the hash tracker.
  ///
  /// ## Type Parameters
  /// - [T]: The type of the field value being updated
  ///
  /// ## Parameters
  /// - [formId]: The unique identifier of the form to update
  /// - [value]: The new value for the field
  /// - [copyWith]: A function that creates a new form state with the updated field
  /// - [clearError]: A function that clears the associated error from the form
  void updateField<T>({
    required String formId,
    required T value,
    required CopyWithField<T> copyWith,
    required ClearError clearError,
  }) {
    final current = state.formsById[formId];
    if (current == null) return;

    final updated = copyWith(
      current.copyWith(errors: clearError(current.errors)),
      value,
    );

    if (current == updated) return; // Prevents useless state emit

    state = state.copyWith(
      formsById: {...state.formsById, formId: updated},
    );
    di.formHashTrackerService.captureInitialSnapshot(state.formsById);
  }

  /// Clears all form data while preserving form IDs.
  ///
  /// Each form is reset to an empty state with only its ID preserved.
  void clearAllForms() {
    final clearedForms = state.formsById.map(
      (id, form) => MapEntry(id, SampleRequestUpdateFormStates(formId: id)),
    );
    state = state.copyWith(formsById: clearedForms);
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // FORM SUBMISSION
  // ═══════════════════════════════════════════════════════════════════════════

  /// Validates and submits the sample allowance update request.
  ///
  /// This method performs the following steps:
  /// 1. Validates that an academic year is selected
  /// 2. Validates that at least one dependent form exists
  /// 3. Validates all forms using [FormValidationService]
  /// 4. Submits the request via [updateSampleRequest]
  ///
  /// ## Parameters
  /// - [onError]: Callback invoked when validation fails. Provides flags for:
  ///   - `pleaseChooseAcademicYear`: No academic year selected
  ///   - `pleaseAddDependents`: No dependent forms added
  Future<void> submit({
    void Function({
      bool? pleaseChooseAcademicYear,
      bool? pleaseAddDependents,
    })?
    onError,
  }) async {
    // Validate academic year
    if (state.academicYear == null) {
      onError?.call(pleaseChooseAcademicYear: true);
      return;
    }

    // Validate at least one form exists
    if (state.formsOrder.isEmpty) {
      onError?.call(pleaseAddDependents: true);
      return;
    }

    // Validate all forms
    final validated = di.formValidationService.validateAll(state);
    final isValid = di.formValidationService.isValidAfterValidation(state, validated);

    state = state.copyWith(formsById: validated);

    if (!isValid) {
      onError?.call();
      return;
    }

    await updateSampleRequest();
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // DATA MAPPING
  // ═══════════════════════════════════════════════════════════════════════════

  /// Populates form states from API response data.
  ///
  /// Converts [SampleAllowancesDetailsContainerEntity] dependents into
  /// form states, including processing attachments via [AttachmentFileService].
  ///
  /// ## Parameters
  /// - [entity]: The container entity from the API response
  Future<void> setFormStates(
    SampleAllowancesDetailsContainerEntity? entity,
  ) async {
    final dependents = entity?.dependents
        ?.whereType<SampleAllowancesDetailsDependentsEntity>()
        .toList();

    if (dependents == null || dependents.isEmpty) return;

    try {
      final entries = await Future.wait(
        dependents.map((element) async {
          final formId = UniqueKey().toString();

          final attachments = await di.attachmentFileService
              .attachmentsEntityWithFiles(
                element.attachments,
              );

          final form = di.formService.mapDetailsToForm(
            formId: formId,
            state: state,
            element: element,
            files: attachments,
          );

          return MapEntry(formId, form);
        }),
      );

      final updatedMap = {...state.formsById};
      final updatedIds = [...state.formIds];

      for (final e in entries) {
        updatedIds.add(e.key);
        updatedMap[e.key] = e.value;
      }

      state = state.copyWith(formIds: updatedIds, formsById: updatedMap);
    } catch (e, st) {
      debugPrint('setFormStates error: $e\n$st');
    }
  }

  /// Sets the academic year from the details response.
  ///
  /// Matches the academic year from the API response with the available
  /// academic years in the state.
  ///
  /// ## Parameters
  /// - [entity]: The entity from the API response
  void setAcademicYearDataFromDetails(
    SampleAllowancesDetailsContainerEntity? entity,
  ) {
    final matched = di.formService.matchAcademicYearFromDetails(state, entity);
    state = state.copyWith(academicYear: matched);
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // API OPERATIONS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Submits the sample allowance update request to the API.
  ///
  /// Updates state with loading, success, or error status.
  /// On success, captures a new hash snapshot to mark data as saved.
  Future<void> updateSampleRequest() async {
    state = state.copyWith(
      updateSampleRequest: const SampleRequestUpdateApiStatus.loading(),
    );
    try {
      final result = await di.updateSampleRequest(
        await state.toEntity(),
      );

      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            updateSampleRequest: SampleRequestUpdateApiStatus.error(
              value.message ?? '',
            ),
          );
        },
        ifRight: (String? value) {
          if (!ref.mounted) return;

          /// Mark current data as saved
          di.formHashTrackerService.captureInitialSnapshot(state.formsById);

          state = state.copyWith(
            updateSampleRequest: SampleRequestUpdateApiStatus.success(
              value,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        updateSampleRequest: SampleRequestUpdateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        updateSampleRequest: const SampleRequestUpdateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  /// Fetches the list of available academic years from the API.
  ///
  /// Updates state with loading, success, or error status.
  Future<void> getAcademicYearData() async {
    state = state.copyWith(
      getAcademicYearData: const SampleRequestUpdateApiStatus.loading(),
    );
    try {
      final result = await di.getAcademicYearData();

      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getAcademicYearData: SampleRequestUpdateApiStatus.error(
              value.message ?? '',
            ),
          );
        },
        ifRight: (List<AcademicYearEntity?>? value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getAcademicYearData: SampleRequestUpdateApiStatus.success(value),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        getAcademicYearData: SampleRequestUpdateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        getAcademicYearData: const SampleRequestUpdateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  /// Fetches the list of dependents for the given academic year.
  ///
  /// Clears the academic year selection on error.
  ///
  /// ## Parameters
  /// - [academicYear]: The academic year string to fetch dependents for
  Future<void> getDependentsNameData(String academicYear) async {
    state = state.copyWith(
      getDependentsNameData: const SampleRequestUpdateApiStatus.loading(),
    );

    try {
      final result = await di.getDependentsNameData(
        GetDependentsEntity(
          academicYear: academicYear,
          requestId: state.requestId,
        ),
      );

      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;

          final response = value.response as Map<String, dynamic>?;
          final errorMessage = response?['message']?.toString();

          state = state.copyWith(
            academicYear: null,
            getDependentsNameData: SampleRequestUpdateApiStatus.error(
              errorMessage ?? (value.message ?? ''),
            ),
          );
        },
        ifRight: (value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getDependentsNameData: SampleRequestUpdateApiStatus.success(
              value,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;

      state = state.copyWith(
        academicYear: null,
        getDependentsNameData: SampleRequestUpdateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;

      state = state.copyWith(
        academicYear: null,
        getDependentsNameData: const SampleRequestUpdateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  /// Fetches the complete sample allowance request details.
  ///
  /// This is the main initialization method when editing an existing request.
  /// It orchestrates loading of:
  /// 1. Request details
  /// 2. Academic year data
  /// 3. Dependents data
  /// 4. Form states from the response
  ///
  /// Also captures the initial hash snapshot for dirty tracking.
  ///
  /// ## Parameters
  /// - [requestId]: The unique identifier of the request to load
  Future<void> getSampleDetailsData(String requestId) async {
    state = state.copyWith(
      getSampleDetailsData: const SampleRequestUpdateApiStatus.loading(),
    );

    try {
      final result = await di.getUniversityDetailsData(requestId);

      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          if (value.key == ApiErrorTypes.noInternet) {
            state = state.copyWith(
              getSampleDetailsData:
                  const SampleRequestUpdateApiStatus.noInternet(),
            );
          } else {
            state = state.copyWith(
              getSampleDetailsData: SampleRequestUpdateApiStatus.error(
                value.message ?? '',
              ),
            );
          }
        },
        ifRight: (SampleAllowancesDetailsContainerEntity? value) async {
          if (!ref.mounted) return;
          state = state.copyWith(
            requestId: requestId,
          );

          await getAcademicYearData();
          setAcademicYearDataFromDetails(value);

          await getDependentsNameData(
            state.academicYear?.academicYear ?? '',
          );
          await setFormStates(value);

          // Capture initial snapshot for dirty tracking
          di.formHashTrackerService.captureInitialSnapshot(state.formsById);

          state = state.copyWith(
            getSampleDetailsData: SampleRequestUpdateApiStatus.success(
              value,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        getSampleDetailsData: SampleRequestUpdateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        getSampleDetailsData: const SampleRequestUpdateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  /// Updates the academic year for an existing request via API.
  ///
  /// Clears dependents data on both success and error as the data
  /// will need to be re-fetched for the new academic year.
  Future<void> updateAcademicYearByAPI() async {
    state = state.copyWith(
      updateAcademicYearData: const SampleRequestUpdateApiStatus.loading(),
    );
    try {
      final result = await di.updateAcademicYear(
        UpdateAcademicYearEntity(
          academicYear: state.academicYear?.academicYear,
          requestId: state.requestId,
        ),
      );
      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            academicYear: null,
            getDependentsNameData: SampleRequestUpdateApiStatus.error(
              value.message ?? '',
            ),
            updateAcademicYearData: SampleRequestUpdateApiStatus.error(
              value.message ?? '',
            ),
          );
        },
        ifRight: (bool? value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getDependentsNameData:
                const SampleRequestUpdateApiStatus.success(
                  (null, null),
                ),
            updateAcademicYearData: SampleRequestUpdateApiStatus.success(
              value,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        academicYear: null,
        getDependentsNameData: SampleRequestUpdateApiStatus.error(
          _mapError(e),
        ),
        updateAcademicYearData: SampleRequestUpdateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        academicYear: null,
        getDependentsNameData: const SampleRequestUpdateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
        updateAcademicYearData: const SampleRequestUpdateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // DELETE OPERATIONS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Deletes a dependent from the request.
  ///
  /// This method:
  /// 1. Calls the delete API via [SampleUpdateRequestDeleteDependentViewModel]
  /// 2. On success, refreshes the dependents list
  /// 3. Removes the form locally from state
  ///
  /// ## Parameters
  /// - [formId]: The unique identifier of the form to delete
  /// - [onError]: Callback invoked with error message on failure
  /// - [onSuccess]: Callback invoked on successful deletion
  Future<void> deleteDependent({
    required String formId,
    void Function(String message)? onError,
    VoidCallback? onSuccess,
  }) async {
    final form = state.formsById[formId];
    if (form == null) return;

    final deleteDependentViewModel = ref.read(
      sampleUpdateRequestDeleteDependentViewModelProvider(
        form.partyNumber ?? '',
      ).notifier,
    );

    final res = await deleteDependentViewModel.deleteDependent(
      form.toDeleteEntity(),
      onSuccess: onSuccess,
      onError: onError,
      onStateChanged: (deleteDependentsState) {
        state = state.copyWith(deleteDependentsData: deleteDependentsState);
      },
    );

    if (!ref.mounted) return;
    if (res) {
      unawaited(
        getDependentsNameData(
          state.academicYear?.academicYear ?? '',
        ),
      );
      state = di.formService.removeForm(state, formId);
    }
  }

  /// Deletes an attachment from a dependent form.
  ///
  /// This method:
  /// 1. Calls the delete API via [SampleUpdateRequestDeleteAttachmentViewModel]
  /// 2. On success, removes the attachment locally from the form state
  ///
  /// ## Parameters
  /// - [formId]: The unique identifier of the form containing the attachment
  /// - [documentId]: The unique identifier of the attachment to delete
  /// - [onError]: Callback invoked with error message on failure
  /// - [onSuccess]: Callback invoked on successful deletion
  Future<void> deleteAttachmentByDocumentID({
    required String formId,
    required String documentId,
    void Function(String message)? onError,
    VoidCallback? onSuccess,
  }) async {
    final form = state.formsById[formId];
    if (form == null) return;

    final deleteViewModel = ref.read(
      sampleUpdateRequestDeleteAttachmentViewModelProvider(
        documentId,
      ).notifier,
    );

    final res = await deleteViewModel.deleteAttachment(
      state.requestId,
      onSuccess: onSuccess,
      onError: onError,
      onStateChanged: (deleteAttachmentState) {
        state = state.copyWith(deleteAttachmentData: deleteAttachmentState);
      },
    );

    if (!ref.mounted) return;

    if (res) {
      updateField<String>(
        formId: formId,
        value: documentId,
        copyWith: (item, documentId) {
          final updated = <SampleDependenceAttachmentsEntity>[
            ...?item.attachments,
          ]..removeWhere((e) => e.documentId == documentId);

          return item.copyWith(
            attachments: updated.isEmpty ? null : updated,
          );
        },
        clearError: (errors) => errors?.copyWith(attachments: null),
      );
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // PRIVATE HELPERS
  // ═══════════════════════════════════════════════════════════════════════════

  /// Formats an exception into a user-friendly error message.
  String _mapError(Exception e) {
    return e.toString().replaceFirst('Exception: ', '');
  }
}
