import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class SampleAllowancesData {
  SampleAllowancesData({
    this.pageNumber,
    this.pageSize,
    this.totalPages,
    this.totalRecords,
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory SampleAllowancesData.fromJson(Map<String, dynamic> json) =>
      SampleAllowancesData(
        pageNumber: JsonConverters.toInt(json['pageNumber']),
        pageSize: JsonConverters.toInt(json['pageSize']),
        totalPages: JsonConverters.toInt(json['totalPages']),
        totalRecords: JsonConverters.toInt(json['totalRecords']),
        data: (json['data'] is List)
            ? (json['data'] as List)
                  .map(SampleAllowances.fromJsonSafe)
                  .whereType<SampleAllowances>()
                  .toList()
            : null,
        isSucceeded: JsonConverters.toBool(json['isSucceeded']),
        message: JsonConverters.toStringSafe(json['message']),
        statusCode: JsonConverters.toInt(json['statusCode']),
      );

  final int? pageNumber;
  final int? pageSize;
  final int? totalPages;
  final int? totalRecords;
  final List<SampleAllowances>? data;
  final bool? isSucceeded;
  final String? message;
  final int? statusCode;
}

class SampleAllowances {
  SampleAllowances({
    this.requestId,
    this.date,
    this.academicYear,
    this.workflowState,
  });

  factory SampleAllowances.fromJson(Map<String, dynamic> json) =>
      SampleAllowances(
        requestId: JsonConverters.toStringSafe(json['RequestID']),
        date: JsonConverters.toStringSafe(
          json['Date'],
        ),
        academicYear: JsonConverters.toStringSafe(
          json['AcademicYear'],
        ),
        workflowState: JsonConverters.toStringSafe(json['WorkflowState']),
      );

  final String? requestId;
  final String? academicYear;
  final String? date;
  final String? workflowState;

  static SampleAllowances? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return SampleAllowances.fromJson(json);
    }
    return null;
  }
}
