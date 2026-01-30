import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';

part 'sample_request_update_form_states.freezed.dart';

@freezed
abstract class SampleRequestUpdateFormStates
    with _$SampleRequestUpdateFormStates {
  const factory SampleRequestUpdateFormStates({
    required String formId,
    @Default(true) bool isFromAPI,
    // ---------- Form values ----------
    DependentsNameEntity? dependentsName,
    String? universityName,
    String? classNumber,
    SemestersEntity? semester,
    String? deservedAmount,
    String? paidAmountReserved,
    String? invoiceAmount,
    String? invoiceNumber,
    List<SampleDependenceAttachmentsEntity>? attachments,
    List<SampleDependenceAttachmentsEntity>? newAttachments,
    // ---------- Form Errors ----------
    SampleRequestUpdateFormErrors? errors,
    // ---------- API Submission Fields ----------
    String? requestID,
    String? partyNumber,
    String? dataAreaId,
    SemestersEntity? initialSemester,
    String? initialInvoiceNumber,

    /// (initialSemester, initialInvoiceNumber) Stores the initial values in state so they can be used by the Delete Dependent API,
    /// which requires the original data instead of the locally modified state.
  }) = _SampleUpdateRequestFormStates;

  factory SampleRequestUpdateFormStates.initial(String id) =>
      SampleRequestUpdateFormStates(
        formId: id,
        isFromAPI: false,
      );

  factory SampleRequestUpdateFormStates.fromDetails(
    String id, {
    DependentsNameEntity? dependentsName,
    String? universityName,
    String? classNumber,
    SemestersEntity? semester,
    String? deservedAmount,
    String? paidAmountReserved,
    String? invoiceAmount,
    String? invoiceNumber,
    List<SampleDependenceAttachmentsEntity>? attachments,
    String? requestID,
    String? partyNumber,
    String? dataAreaId,
    SemestersEntity? initialSemester,
    String? initialInvoiceNumber,
  }) => SampleRequestUpdateFormStates(
    formId: id,
    dependentsName: dependentsName,
    universityName: universityName,
    classNumber: classNumber,
    semester: semester,
    deservedAmount: deservedAmount,
    paidAmountReserved: paidAmountReserved,
    invoiceAmount: invoiceAmount,
    invoiceNumber: invoiceNumber,
    attachments: attachments,
    requestID: requestID,
    partyNumber: partyNumber,
    dataAreaId: dataAreaId,
    initialSemester: initialSemester,
    initialInvoiceNumber: initialInvoiceNumber,
  );

  const SampleRequestUpdateFormStates._();
}
