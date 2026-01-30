/// Service for form validation logic in sample allowance update requests.
///
/// This file contains the [FormValidationService] class, which encapsulates
/// the validation logic for sample allowance forms, separating validation
/// concerns from the ViewModel layer.
///
/// {@category Sample Allowances}
/// {@category ViewModels}
library;

import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/validator/sample_update_request_form_base_validator.dart';

/// A service responsible for validating sample allowance update forms.
///
/// This service coordinates the validation of all forms in the state using
/// the injected [formValidator]. It provides a clean separation between
/// validation logic and UI/state management concerns.
///
/// ## Responsibilities
///
/// - Validate all forms in a given state
/// - Attach error objects to forms that fail validation
/// - Determine if all forms are valid after validation
///
/// See also:
/// - [SampleUpdateRequestFormBaseValidator] for the validator interface
/// - [SampleRequestUpdateFormErrors] for the error structure
class FormValidationService {
  /// Creates a new [FormValidationService] with the specified validator.
  ///
  /// [formValidator] The validator instance used to validate individual forms.
  const FormValidationService({
    required this.formValidator,
  });

  /// The validator used to validate individual form states.
  ///
  /// This validator is responsible for checking each form's fields
  /// and returning any validation errors found.
  final SampleUpdateRequestFormBaseValidator<
    SampleRequestUpdateFormStates,
    SampleRequestUpdateFormErrors,
    SampleRequestUpdateState
  >
  formValidator;

  /// Validates all forms in the state and returns an updated forms map.
  ///
  /// This method iterates through all forms in [state.formIds], validates
  /// each one using [formValidator], and returns a new map where each form
  /// has its [errors] property set appropriately:
  ///
  /// - If validation fails: errors are attached to the form
  /// - If validation passes: errors are set to null
  ///
  /// [state] The current state containing all forms to validate.
  ///
  /// Returns a new map of form IDs to form states with error information.
  Map<String, SampleRequestUpdateFormStates> validateAll(
    SampleRequestUpdateState state,
  ) {
    final updatedFormsById = {...state.formsById};

    for (final id in state.formIds) {
      final form = updatedFormsById[id];
      if (form == null) continue;

      final errors = formValidator.validate(form, state);

      updatedFormsById[id] = form.copyWith(
        errors: errors.hasErrors ? errors : null,
      );
    }

    return updatedFormsById;
  }

  /// Checks if all forms are valid based on a previously validated map.
  ///
  /// This method should be called after [validateAll] to determine
  /// if all forms passed validation. A form is considered valid if
  /// its [errors] property is null.
  ///
  /// [state] The state containing the list of form IDs to check.
  /// [validatedMap] The map returned by a previous call to [validateAll].
  ///
  /// Returns `true` if all forms have no errors, `false` otherwise.
  bool isValidAfterValidation(
    SampleRequestUpdateState state,
    Map<String, SampleRequestUpdateFormStates> validatedMap,
  ) {
    return state.formIds.every((id) => validatedMap[id]?.errors == null);
  }
}
