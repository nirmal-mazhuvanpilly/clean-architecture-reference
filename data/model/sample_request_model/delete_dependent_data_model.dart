import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class DeleteDependentDataModel {
  DeleteDependentDataModel({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory DeleteDependentDataModel.fromJson(Map<String, dynamic> json) =>
      DeleteDependentDataModel(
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
