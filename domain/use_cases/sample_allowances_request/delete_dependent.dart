import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

class DeleteDependent {
  DeleteDependent(this.repository);

  final SampleAllowancesRepository repository;

  Future<Either<ResponseError, bool?>> call(
    DeleteDependentEntity param,
  ) {
    return repository.deleteDependent(param);
  }
}
