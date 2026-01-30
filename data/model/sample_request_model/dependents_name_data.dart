import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class DependentsNameDataModel {
  DependentsNameDataModel({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory DependentsNameDataModel.fromJson(Map<String, dynamic> json) {
    return DependentsNameDataModel(
      data: DependentsData.fromJsonSafe(json['data']),
      isSucceeded: JsonConverters.toBool(json['isSucceeded']),
      message: JsonConverters.toStringSafe(json['message']),
      statusCode: JsonConverters.toInt(json['statusCode']),
    );
  }

  static DependentsNameDataModel? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return DependentsNameDataModel.fromJson(json);
    }
    return null;
  }

  final DependentsData? data;
  final bool? isSucceeded;
  final String? message;
  final int? statusCode;
}

class DependentsData {
  DependentsData({
    this.requestId,
    this.dependents,
  });

  factory DependentsData.fromJson(Map<String, dynamic> json) {
    return DependentsData(
      requestId: JsonConverters.toStringSafe(json['requestId']),
      dependents: (json['dependents'] is List)
          ? (json['dependents'] as List)
                .map(Dependents.fromJsonSafe)
                .whereType<Dependents>()
                .toList()
          : null,
    );
  }

  static DependentsData? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return DependentsData.fromJson(json);
    }
    return null;
  }

  final String? requestId;
  final List<Dependents>? dependents;
}

class Dependents {
  Dependents({
    this.name,
    this.partyNumber,
    this.deservedAmount,
  });

  factory Dependents.fromJson(Map<String, dynamic> json) {
    return Dependents(
      name: JsonConverters.toStringSafe(json['name']),
      partyNumber: JsonConverters.toStringSafe(json['partyNumber']),
      deservedAmount: JsonConverters.toStringSafe(json['deservedAmount']),
    );
  }

  static Dependents? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return Dependents.fromJson(json);
    }
    return null;
  }

  final String? name;
  final String? partyNumber;
  final String? deservedAmount;
}
