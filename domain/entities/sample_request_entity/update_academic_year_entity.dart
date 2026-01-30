class UpdateAcademicYearEntity {
  UpdateAcademicYearEntity({this.requestId, this.academicYear});

  final String? requestId;
  final String? academicYear;

  Map<String, dynamic> toJson() {
    return {
      'RequestID': requestId,
      'AcademicYear': academicYear,
    };
  }
}
