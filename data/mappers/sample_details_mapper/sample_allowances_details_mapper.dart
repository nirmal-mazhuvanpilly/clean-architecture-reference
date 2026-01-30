import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

extension SampleDetailsRecordMapper on SampleAllowancesDetailsRecordData {
  SampleAllowancesDetailsContainerEntity toEntity() {
    return SampleAllowancesDetailsContainerEntity(
      allowance: data?.sampleAllowance?.toEntity(),
      dependents: (data?.sampleAllowanceDependents ?? [])
          .map(
            (e) => e.toEntity(
              requestID: data?.sampleAllowance?.requestId,
              dataAreaId: data?.sampleAllowance?.dataAreaId,
            ),
          )
          .toList(),
    );
  }
}

extension SampleAllowanceMapper on SampleAllowance {
  SampleAllowancesDetailsEntity toEntity() {
    return SampleAllowancesDetailsEntity(
      requestId: requestId,
      transactionDate: date,
      workflowState: workflowState,
      pendingWKAppovalUsers: pendingWKAppovalUsers,
      academicYear: academicYear,
      paymentStatus: payment,
    );
  }
}

extension SampleDependentsMapper on SampleAllowanceDependents {
  SampleAllowancesDetailsDependentsEntity toEntity({
    String? requestID,
    String? dataAreaId,
  }) {
    return SampleAllowancesDetailsDependentsEntity(
      name: name,
      academicYear: academicYear,
      universityName: universityName,
      classNo: classNo,
      semesters: semesters,
      invoiceNo: invoiceNo,
      invoiceAmount: invoiceAmount,
      deservedAmount: deservedAmount,
      paidAmountReserved: paidAmountReserved,
      attachments: (attachments ?? []).map((e) => e?.toEntity()).toList(),
      requestID: requestID,
      partyNumber: partyNumber,
      dataAreaId: dataAreaId,
    );
  }
}

extension SampleDependentsAttachmentMapper
    on SampleDependentsAttachments {
  SampleDependenceAttachmentsEntity toEntity() {
    return SampleDependenceAttachmentsEntity(
      documentId: documentId,
      fileName: fileName,
      fileType: fileType,
      attachmentLink: attachmentLink,
    );
  }
}
