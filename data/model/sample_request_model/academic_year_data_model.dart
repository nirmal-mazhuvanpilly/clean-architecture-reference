import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class AcademicYearDataModel {
  AcademicYearDataModel({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory AcademicYearDataModel.fromJson(Map<String, dynamic> json) {
    return AcademicYearDataModel(
      data: (json['data'] is List)
          ? (json['data'] as List)
                .map(Academics.fromJsonSafe)
                .whereType<Academics>()
                .toList()
          : null,
      isSucceeded: JsonConverters.toBool(json['isSucceeded']),
      message: JsonConverters.toStringSafe(json['message']),
      statusCode: JsonConverters.toInt(json['statusCode']),
    );
  }

  static AcademicYearDataModel? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return AcademicYearDataModel.fromJson(json);
    }
    return null;
  }

  final List<Academics>? data;
  final bool? isSucceeded;
  final String? message;
  final int? statusCode;
}

class Academics {
  Academics({
    this.dataAreaId,
    this.grade,
    this.academicYear,
    this.titleId,
    this.dataArea,
    this.startDate,
    this.endDate,
    this.sampleAmount,
  });

  factory Academics.fromJson(Map<String, dynamic> json) {
    return Academics(
      dataAreaId: JsonConverters.toStringSafe(json['dataAreaId']),
      grade: JsonConverters.toStringSafe(json['Grade']),
      academicYear: JsonConverters.toStringSafe(json['AcademicYear']),
      titleId: JsonConverters.toStringSafe(json['TitleId']),
      dataArea: JsonConverters.toStringSafe(json['DataArea']),
      startDate: JsonConverters.toStringSafe(json['StartDate']),
      endDate: JsonConverters.toStringSafe(json['EndDate']),
      sampleAmount: JsonConverters.toInt(json['SampleAmount']),
    );
  }

  static Academics? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return Academics.fromJson(json);
    }
    return null;
  }

  final String? dataAreaId;
  final String? grade;
  final String? academicYear;
  final String? titleId;
  final String? dataArea;
  final String? startDate;
  final String? endDate;
  final int? sampleAmount;
}
