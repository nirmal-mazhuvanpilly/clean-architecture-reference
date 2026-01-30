import 'package:equatable/equatable.dart';

class DependentsNameEntity extends Equatable {
  const DependentsNameEntity({
    this.requestId,
    this.name,
    this.partyNumber,
    this.deservedAmount,
  });

  final String? requestId;
  final String? name;
  final String? partyNumber;
  final String? deservedAmount;

  @override
  List<Object?> get props => [
    requestId,
    name,
    partyNumber,
    deservedAmount,
  ];
}
