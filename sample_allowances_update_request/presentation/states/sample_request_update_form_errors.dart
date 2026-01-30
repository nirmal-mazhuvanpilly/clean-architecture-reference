import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

part 'sample_request_update_form_errors.freezed.dart';

@freezed
abstract class SampleRequestUpdateFormErrors
    with _$SampleRequestUpdateFormErrors {
  const factory SampleRequestUpdateFormErrors({
    ValidationError? academicYear,
    ValidationError? dependantsName,
    ValidationError? universityName,
    ValidationError? classNumber,
    ValidationError? semester,
    ValidationError? invoiceAmount,
    ValidationError? invoiceNumber,
    ValidationError? attachments,
  }) = _SampleRequestUpdateFormErrors;

  const SampleRequestUpdateFormErrors._();

  bool get hasErrors =>
      academicYear != null ||
      dependantsName != null ||
      universityName != null ||
      classNumber != null ||
      semester != null ||
      invoiceAmount != null ||
      invoiceNumber != null ||
      attachments != null;
}
