import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/dependencies/sample_request_create_di_provider.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_request_create_view_model.g.dart';

// 🎯 Define a typedef for the copyWith function
typedef CopyWithField<T> =
    SampleRequestFormStates Function(
      SampleRequestFormStates item,
      T value,
    );

// 🧹 Define a typedef for the error clearing function
typedef ClearError =
    SampleRequestFormErrors? Function(SampleRequestFormErrors? errors);

@riverpod
class SampleRequestCreateViewModel
    extends _$SampleRequestCreateViewModel {
  late final SampleRequestCreateDI di;

  @override
  SampleRequestCreateState build() {
    _loadInitialData();
    return SampleRequestCreateState.initial();
  }

  void _loadInitialData() {
    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) {
        di = ref.read(sampleRequestCreateDIProvider);
        unawaited(getAcademicYearData()); // Academic year initially called
      },
    );
  }

  // ✨ Function to get dependents list
  List<DependentsNameEntity>? _extractDependents() {
    return state.getDependentsNameData.maybeWhen(
      success: (data) => (data.$1 ?? [])
          .whereType<DependentsNameEntity>()
          .toList(), // Where $1 is a Record field introduced in Dart 3.0
      orElse: () => null,
    );
  }

  // ✨ Function to add dependents
  Future<void> addToList({
    void Function({bool? isLimitExceeded, bool? pleaseChooseAcademicYear})?
    onError,
  }) async {
    // ✅ Handle when academic year is empty
    if (state.academicYear == null) {
      onError?.call(pleaseChooseAcademicYear: true);
      return;
    }

    var dependents = _extractDependents();

    if (dependents == null || dependents.isEmpty) {
      if (state.requestID != null) {
        await updateAcademicYearByAPI(); // Update academic year when request ID is null or empty
      }
      await getDependentsNameData(state.academicYear?.academicYear ?? '');
      dependents = _extractDependents();
    }

    // ✅ Stop if dependents is empty or null
    if (dependents == null || dependents.isEmpty) return;

    // ✅ Stop if reached max
    if (state.formIds.isNotEmpty && state.formIds.length >= dependents.length) {
      onError?.call(isLimitExceeded: true);
      return;
    }

    // ✅ Validate ALL forms BEFORE adding new one
    final updatedFormsById = {...state.formsById};

    for (final id in state.formIds) {
      final form = state.formsById[id]!;
      final errors = di.formValidator.validate(form, state);

      updatedFormsById[id] = form.copyWith(
        errors: errors.hasErrors ? errors : null,
      );
    }

    final isValid = updatedFormsById.values
        .where((f) => state.formIds.contains(f.formId))
        .every((f) => f.errors == null);

    if (!isValid) {
      state = state.copyWith(formsById: updatedFormsById);
      onError?.call();
      return;
    }

    // ✅ finally add the new form if valid
    final newId = UniqueKey().toString();
    final newForm = SampleRequestFormStates.initial(newId);

    state = state.copyWith(
      formIds: [...state.formIds, newId],
      formsById: {
        ...updatedFormsById,
        newId: newForm,
      },
    );
  }

  // ✨ Function to remove dependents
  void removeForm(String formId) {
    final updatedIds = [...state.formIds]..remove(formId);
    final updatedMap = {...state.formsById}..remove(formId);

    state = state.copyWith(
      formIds: updatedIds,
      formsById: updatedMap,
    );
  }

  void updateAcademicYear({
    required AcademicYearEntity? value,
  }) {
    if (state.academicYear?.academicYear == value?.academicYear) {
      return; // Avoid
    }
    state = state.copyWith(
      academicYear: value,
      getDependentsNameData: const SampleRequestCreateApiStatus.success(
        (null, null), // Make Dependents null when academic year changes
      ),
    );
    clearAll(); // Clear all forms
  }

  void clearAll() {
    final clearedForms = state.formsById.map(
      (id, form) => MapEntry(id, SampleRequestFormStates(formId: id)),
    );
    state = state.copyWith(formsById: clearedForms);
  }

  // ✨✨✨ Common function to update the fields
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

    state = state.copyWith(
      formsById: {
        ...state.formsById,
        formId: updated,
      },
    );
  }

  Future<void> submit({
    void Function({
      bool? pleaseChooseAcademicYear,
      bool? pleaseAddDependents,
    })?
    onError,
  }) async {
    // Show snack bar if no academic year is selected
    if (state.academicYear == null) {
      onError?.call(pleaseChooseAcademicYear: true);
      return;
    }

    // No action if form is empty
    if (state.formsOrder.isEmpty) {
      onError?.call(pleaseAddDependents: true);
      return;
    }

    // 1️⃣ Validate all forms and update formsById with errors
    final updatedFormsById = <String, SampleRequestFormStates>{
      ...state.formsById,
    };

    for (final id in state.formIds) {
      final form = state.formsById[id];
      if (form == null) continue;

      final errors = di.formValidator.validate(form, state);

      updatedFormsById[id] = form.copyWith(
        errors: errors.hasErrors ? errors : null,
      );
    }

    // 2️⃣ Save validation results in state (Map update)
    state = state.copyWith(formsById: updatedFormsById);

    // 3️⃣ Check validity (only current forms)
    final isValid = state.formIds.every((id) {
      final form = updatedFormsById[id];
      return form != null && form.errors == null;
    });

    if (!isValid) {
      onError?.call();
      return;
    }

    // 4️⃣ Proceed with API call

    await createSampleRequest();
  }

  Future<void> createSampleRequest() async {
    state = state.copyWith(
      createSampleRequest: const SampleRequestCreateApiStatus.loading(),
    );
    try {
      final result = await di.createSampleRequest(
        await state.toEntity(choosed: 'Yes'),
      );
      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            createSampleRequest: SampleRequestCreateApiStatus.error(
              value.message ?? '',
            ),
          );
        },
        ifRight: (String? value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            createSampleRequest: SampleRequestCreateApiStatus.success(
              value,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        createSampleRequest: SampleRequestCreateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        createSampleRequest: const SampleRequestCreateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  Future<void> getAcademicYearData() async {
    state = state.copyWith(
      getAcademicYearData: const SampleRequestCreateApiStatus.loading(),
    );
    try {
      final result = await di.getAcademicYearData();
      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getAcademicYearData: SampleRequestCreateApiStatus.error(
              value.message ?? '',
            ),
          );
        },
        ifRight: (List<AcademicYearEntity?>? value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getAcademicYearData: SampleRequestCreateApiStatus.success(value),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        getAcademicYearData: SampleRequestCreateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        getAcademicYearData: const SampleRequestCreateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  Future<void> getDependentsNameData(String academicYear) async {
    state = state.copyWith(
      getDependentsNameData: const SampleRequestCreateApiStatus.loading(),
    );
    try {
      final result = await di.getDependentsNameData(
        GetDependentsEntity(
          academicYear: academicYear,
          requestId: state.requestID,
        ),
      );
      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          final response = value.response as Map<String, dynamic>?;
          final errorMessage = response?['message']?.toString();
          state = state.copyWith(
            academicYear:
                null, // Clear Academics year when dependents becomes empty
            getDependentsNameData: SampleRequestCreateApiStatus.error(
              errorMessage ?? (value.message ?? ''),
            ),
          );
        },
        ifRight: (value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getDependentsNameData: SampleRequestCreateApiStatus.success(
              value,
            ),
            requestID: value.$2,
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        academicYear:
            null, // Clear Academics year when dependents becomes empty
        getDependentsNameData: SampleRequestCreateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        academicYear:
            null, // Clear Academics year when dependents becomes empty
        getDependentsNameData: const SampleRequestCreateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  Future<void> updateAcademicYearByAPI() async {
    state = state.copyWith(
      updateAcademicYearData: const SampleRequestCreateApiStatus.loading(),
    );
    try {
      final result = await di.updateAcademicYear(
        UpdateAcademicYearEntity(
          academicYear: state.academicYear?.academicYear,
          requestId: state.requestID,
        ),
      );
      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            academicYear:
                null, // Clear Academics year when dependents becomes empty
            getDependentsNameData: SampleRequestCreateApiStatus.error(
              value.message ?? '',
            ), // Clear dependents when academic year fails
            updateAcademicYearData: SampleRequestCreateApiStatus.error(
              value.message ?? '',
            ),
          );
        },
        ifRight: (bool? value) {
          if (!ref.mounted) return;
          state = state.copyWith(
            getDependentsNameData:
                const SampleRequestCreateApiStatus.success(
                  (null, null),
                ), // Clear dependents when academic year changes
            updateAcademicYearData: SampleRequestCreateApiStatus.success(
              value,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        academicYear:
            null, // Clear Academics year when dependents becomes empty
        getDependentsNameData: SampleRequestCreateApiStatus.error(
          _mapError(e),
        ), // Clear dependents when academic year fails
        updateAcademicYearData: SampleRequestCreateApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        academicYear:
            null, // Clear Academics year when dependents becomes empty
        getDependentsNameData: const SampleRequestCreateApiStatus.error(
          'Something went wrong. Please try again.',
        ), // Clear dependents when academic year fails
        updateAcademicYearData: const SampleRequestCreateApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  String _mapError(Exception e) {
    return e.toString().replaceFirst('Exception: ', '');
  }
}
