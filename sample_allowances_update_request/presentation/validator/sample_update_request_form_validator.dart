import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/validator/sample_update_request_form_base_validator.dart';
import 'package:sample_allowances/src/utils/validators/validator_types/validator_types.dart';

class SampleUpdateRequestFormValidator
    with
        SampleUpdateRequestFormBaseValidator<
          SampleRequestUpdateFormStates,
          SampleRequestUpdateFormErrors,
          SampleRequestUpdateState
        > {
  SampleUpdateRequestFormValidator({
    required this.academicYearValidator,
    required this.dependentsNameValidator,
    required this.universityNameValidator,
    required this.classNumberValidator,
    required this.semestersValidator,
    required this.invoiceAmountValidator,
    required this.invoiceNumberValidator,
    required this.attachmentsValidator,
  });

  final BaseValidator<AcademicYearEntity?> academicYearValidator;
  final BaseValidator<DependentsNameEntity?> dependentsNameValidator;
  final BaseValidator<String?> universityNameValidator;
  final BaseValidator<String?> classNumberValidator;
  final BaseValidator<SemestersEntity?> semestersValidator;
  final BaseValidator<MaxInvoiceAmountArgs?> invoiceAmountValidator;
  final BaseValidator<String?> invoiceNumberValidator;
  final BaseValidator<List<List<SampleDependenceAttachmentsEntity>>?>
  attachmentsValidator;

  @override
  SampleRequestUpdateFormErrors validate(
    SampleRequestUpdateFormStates state,
    SampleRequestUpdateState createState,
  ) {
    return SampleRequestUpdateFormErrors(
      academicYear: academicYearValidator.validate(createState.academicYear),
      dependantsName: dependentsNameValidator.validate(state.dependentsName),
      universityName: universityNameValidator.validate(state.universityName),
      classNumber: classNumberValidator.validate(state.classNumber),
      semester: semestersValidator.validate(state.semester),
      invoiceAmount: invoiceAmountValidator.validate(
        MaxInvoiceAmountArgs(
          invoiceAmount: state.invoiceAmount,
          deservedAmount: state.deservedAmount,
        ),
      ),
      invoiceNumber: invoiceNumberValidator.validate(state.invoiceNumber),
      attachments: attachmentsValidator.validate([
        ?state.attachments,
        ?state.newAttachments,
      ]),
    );
  }
}
