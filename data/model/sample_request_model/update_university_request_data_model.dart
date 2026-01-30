import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class UpdateUniversityRequestDataModel {
  UpdateUniversityRequestDataModel({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory UpdateUniversityRequestDataModel.fromJson(Map<String, dynamic> json) =>
      UpdateUniversityRequestDataModel(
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
