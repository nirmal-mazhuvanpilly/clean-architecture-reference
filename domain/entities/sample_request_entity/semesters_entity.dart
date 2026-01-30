import 'package:equatable/equatable.dart';

class SemestersEntity extends Equatable {
  const SemestersEntity({
    this.id,
    this.name,
    this.value,
  });

  final String? id;
  final String? name;
  final String? value;

  @override
  List<Object?> get props => [id, name, value];
}
