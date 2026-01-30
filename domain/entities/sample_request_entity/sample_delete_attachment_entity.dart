class SampleDeleteAttachmentEntity {
  const SampleDeleteAttachmentEntity({
    this.requestId,
    this.requestType,
    this.documentID,
  });

  final String? requestId;
  final String? requestType;
  final String? documentID;

  Map<String, dynamic> toJson() {
    return {
      '_RequestId': requestId,
      '_RequestType': requestType,
      '_documentID': documentID,
    };
  }
}
