import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class UpdateAcademicYearDataModel {
  UpdateAcademicYearDataModel({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory UpdateAcademicYearDataModel.fromJson(Map<String, dynamic> json) =>
      UpdateAcademicYearDataModel(
        data: JsonConverters.toStringSafe(json['data']),
        isSucceeded: JsonConverters.toBool(json['isSucceeded']),
        message: JsonConverters.toStringSafe(json['message']),
        statusCode: JsonConverters.toInt(json['statusCode']),
      );

  final String? data;
  final bool? isSucceeded;
  final String? message;
  final int? statusCode;
}
