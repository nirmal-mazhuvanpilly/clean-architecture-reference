class SampleAllowancesEntity {
  const SampleAllowancesEntity({
    this.dataAreaId,
    this.requestId,
    this.date,
    this.personnelNumber,
    this.academicYear,
    this.grade,
    this.workflowState,
    this.startDate,
    this.hcmWorker,
    this.payJournalIdRef,
    this.payment,
  });

  final String? dataAreaId;
  final String? requestId;
  final String? date;
  final String? personnelNumber;
  final String? academicYear;
  final String? grade;
  final String? workflowState;
  final String? startDate;
  final int? hcmWorker;
  final String? payJournalIdRef;
  final String? payment;
}
