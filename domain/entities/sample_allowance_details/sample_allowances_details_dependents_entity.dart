import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

class SampleAllowancesDetailsDependentsEntity {
  const SampleAllowancesDetailsDependentsEntity({
    this.name,
    this.academicYear,
    this.universityName,
    this.classNo,
    this.semesters,
    this.invoiceNo,
    this.invoiceAmount,
    this.deservedAmount,
    this.paidAmountReserved,
    this.attachments,
    this.requestID,
    this.partyNumber,
    this.dataAreaId,
  });

  final String? name;
  final String? academicYear;
  final String? universityName;
  final String? classNo;
  final String? semesters;
  final String? invoiceNo;
  final String? invoiceAmount;
  final String? deservedAmount;
  final String? paidAmountReserved;
  final List<SampleDependenceAttachmentsEntity?>? attachments;
  final String? requestID;
  final String? partyNumber;
  final String? dataAreaId;
}
