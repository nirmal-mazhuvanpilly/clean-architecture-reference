/// Service for managing form state operations in sample allowance updates.
///
/// This file contains the [UpdateFormService] class, which provides
/// pure functions for manipulating the state of sample allowance
/// update forms without side effects.
///
/// {@category Sample Allowances}
/// {@category ViewModels}
library;

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';

/// A service that provides pure operations for managing form state.
///
/// This service encapsulates form manipulation logic, providing methods
/// to add, remove, clear, and map forms. All methods are pure functions
/// that return new state objects rather than mutating existing state.
///
/// ## Design Principles
///
/// - **Immutability**: All methods return new state objects
/// - **Single Responsibility**: Only handles form state manipulation
/// - **Stateless**: The service itself holds no state
///
/// See also:
/// - [SampleRequestUpdateState] for the state structure
/// - [SampleRequestUpdateFormStates] for individual form state
class UpdateFormService {
  /// Creates a new [UpdateFormService] instance.
  const UpdateFormService();

  /// Adds a new empty form to the state.
  ///
  /// Creates a new form with a unique ID generated using [UniqueKey]
  /// and adds it to both the form IDs list and the forms map.
  ///
  /// [state] The current state to add the form to.
  ///
  /// Returns a new state with the added form.
  SampleRequestUpdateState addNewForm(
    SampleRequestUpdateState state,
  ) {
    final newId = UniqueKey().toString();
    final newForm = SampleRequestUpdateFormStates.initial(newId);

    return state.copyWith(
      formIds: [...state.formIds, newId],
      formsById: {...state.formsById, newId: newForm},
    );
  }

  /// Removes a form from the state.
  ///
  /// Removes the form with the given [formId] from both the form IDs
  /// list and the forms map. If the form doesn't exist, returns the
  /// original state unchanged.
  ///
  /// [state] The current state to remove the form from.
  /// [formId] The unique identifier of the form to remove.
  ///
  /// Returns a new state without the specified form.
  SampleRequestUpdateState removeForm(
    SampleRequestUpdateState state,
    String formId,
  ) {
    if (!state.formsById.containsKey(formId)) return state;

    return state.copyWith(
      formIds: [...state.formIds]..remove(formId),
      formsById: {...state.formsById}..remove(formId),
    );
  }

  /// Clears all form data while preserving form IDs.
  ///
  /// Resets all forms to their initial empty state without removing
  /// them. This is useful for implementing a "clear all" feature
  /// that maintains the form structure.
  ///
  /// [state] The current state to clear.
  ///
  /// Returns a new state with all forms reset to initial values.
  SampleRequestUpdateState clearAll(
    SampleRequestUpdateState state,
  ) {
    if (state.formsById.isEmpty) return state;

    return state.copyWith(
      formsById: {
        for (final id in state.formsById.keys)
          id: SampleRequestUpdateFormStates(formId: id),
      },
    );
  }

  /// Matches a semester string from the API to a [SemestersEntity].
  ///
  /// Converts the raw semester string (e.g., "Semester1", "Semester2")
  /// to the corresponding [SemestersEntity] with full metadata including
  /// ID, display name, and value.
  ///
  /// [element] The dependent details containing the semester string.
  ///
  /// Returns the matching [SemestersEntity], or `null` if no match found.
  ///
  /// ## Semester Mapping
  ///
  /// | API Value   | Display Name |
  /// |------------|--------------|
  /// | Semester1  | Semester 1   |
  /// | Semester2  | Semester 2   |
  /// | Semester3  | Semester 3   |
  /// | Semester4  | All          |
  SemestersEntity? matchedSemester(
    SampleAllowancesDetailsDependentsEntity element,
  ) {
    if (element.semesters == null ||
        (element.semesters?.trim().isEmpty ?? true)) {
      return null;
    }

    const mapper = <String, SemestersEntity>{
      'Semester1': SemestersEntity(
        id: '1',
        name: 'Semester 1',
        value: 'Semester1',
      ),
      'Semester2': SemestersEntity(
        id: '2',
        name: 'Semester 2',
        value: 'Semester2',
      ),
      'Semester3': SemestersEntity(
        id: '3',
        name: 'Semester 3',
        value: 'Semester3',
      ),
      'Semester4': SemestersEntity(id: '4', name: 'All', value: 'Semester4'),
    };

    return mapper[element.semesters];
  }

  /// Matches an academic year from API response to state data.
  ///
  /// Searches the academic years loaded in the state for one that
  /// matches the academic year from the details entity.
  ///
  /// [state] The current state containing loaded academic years.
  /// [entity] The container entity with allowance details.
  ///
  /// Returns the matching [AcademicYearEntity], or `null` if not found.
  AcademicYearEntity? matchAcademicYearFromDetails(
    SampleRequestUpdateState state,
    SampleAllowancesDetailsContainerEntity? entity,
  ) {
    final academicYearFromEntity = entity?.allowance?.academicYear;
    if (academicYearFromEntity == null) return null;

    return state.getAcademicYearData.maybeWhen(
      success: (list) => list?.firstWhereOrNull(
        (e) => e?.academicYear == academicYearFromEntity,
      ),
      orElse: () => null,
    );
  }

  /// Maps dependent details from the API to a form state object.
  ///
  /// This method transforms API response data into a form state that
  /// can be used in the UI. It handles:
  ///
  /// - Creating a [DependentsNameEntity] from the element data
  /// - Matching the semester to the appropriate entity
  /// - Populating all form fields with values from the API
  /// - Attaching existing attachments with file objects
  ///
  /// [formId] The unique identifier for the new form.
  /// [state] The current state (used for matching entities).
  /// [element] The dependent details from the API response.
  /// [files] Pre-processed attachment files for this dependent.
  ///
  /// Returns a fully populated [SampleRequestUpdateFormStates].
  SampleRequestUpdateFormStates mapDetailsToForm({
    required String formId,
    required SampleRequestUpdateState state,
    required SampleAllowancesDetailsDependentsEntity element,
    required List<SampleDependenceAttachmentsEntity> files,
  }) {
    final matchedDependent = DependentsNameEntity(
      name: element.name,
      deservedAmount: element.deservedAmount,
      partyNumber: element.partyNumber,
      requestId: element.requestID,
    );

    return SampleRequestUpdateFormStates.fromDetails(
      formId,
      dependentsName: matchedDependent,
      universityName: element.universityName,
      classNumber: element.classNo,
      semester: matchedSemester(element),
      deservedAmount: matchedDependent.deservedAmount,
      paidAmountReserved: element.paidAmountReserved,
      invoiceAmount: element.invoiceAmount,
      invoiceNumber: element.invoiceNo,
      attachments: files,
      requestID: element.requestID,
      partyNumber: element.partyNumber,
      dataAreaId: element.dataAreaId,
      initialSemester: matchedSemester(element),
      initialInvoiceNumber: element.invoiceNo,
    );
  }
}
