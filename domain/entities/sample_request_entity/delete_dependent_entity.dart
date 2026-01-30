class DeleteDependentEntity {
  DeleteDependentEntity({
    this.requestID,
    this.partyNumber,
    this.semesters,
    this.invoiceNum,
    this.dataAreaId,
  });

  final String? requestID;
  final String? partyNumber;
  final String? semesters;
  final String? invoiceNum;
  final String? dataAreaId;

  Map<String, dynamic> toJson() => {
    'requestID': requestID,
    'partyNumber': partyNumber,
    'semesters': semesters,
    'invoiceNum': invoiceNum,
    'dataAreaId': dataAreaId,
  };
}
