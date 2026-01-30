class GetDependentsEntity {
  GetDependentsEntity({this.requestId, this.academicYear});

  final String? requestId;
  final String? academicYear;

  Map<String, dynamic> toJson() {
    return {
      'academicYear': academicYear,
      if (requestId != null) 'RequestID': requestId,
    };
  }
}
