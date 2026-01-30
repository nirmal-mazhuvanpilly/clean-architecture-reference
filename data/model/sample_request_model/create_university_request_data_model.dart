import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class CreateUniversityRequestDataModel {
  CreateUniversityRequestDataModel({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory CreateUniversityRequestDataModel.fromJson(Map<String, dynamic> json) =>
      CreateUniversityRequestDataModel(
        data: CreateUniversityRequestDataDataResponse.fromJsonSafe(json['data']),
        isSucceeded: JsonConverters.toBool(json['isSucceeded']),
        message: JsonConverters.toStringSafe(json['message']),
        statusCode: JsonConverters.toInt(json['statusCode']),
      );

  final CreateUniversityRequestDataDataResponse? data;
  final bool? isSucceeded;
  final String? message;
  final int? statusCode;
}

class CreateUniversityRequestDataDataResponse {
  CreateUniversityRequestDataDataResponse({
    this.requestId,
  });

  factory CreateUniversityRequestDataDataResponse.fromJson(
    Map<String, dynamic> json,
  ) => CreateUniversityRequestDataDataResponse(
    requestId: JsonConverters.toStringSafe(json['RequestID']),
  );

  static CreateUniversityRequestDataDataResponse? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return CreateUniversityRequestDataDataResponse.fromJson(json);
    }
    return null;
  }

  final String? requestId;
}
