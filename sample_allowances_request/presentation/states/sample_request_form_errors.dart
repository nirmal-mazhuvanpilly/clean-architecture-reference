import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

part 'sample_request_form_errors.freezed.dart';

@freezed
abstract class SampleRequestFormErrors with _$SampleRequestFormErrors {
  const factory SampleRequestFormErrors({
    ValidationError? academicYear,
    ValidationError? dependantsName,
    ValidationError? universityName,
    ValidationError? classNumber,
    ValidationError? semester,
    ValidationError? invoiceAmount,
    ValidationError? invoiceNumber,
    ValidationError? attachments,
  }) = _SampleRequestFormErrors;

  const SampleRequestFormErrors._();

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
