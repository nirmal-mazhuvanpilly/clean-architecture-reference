import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

class CreateSampleRequest {
  CreateSampleRequest(this.repository);

  final SampleAllowancesRepository repository;

  Future<Either<ResponseError, String?>> call(
    SampleRequestCreateFormEntity createSampleRequest,
  ) {
    return repository.createSampleRequest(createSampleRequest);
  }
}
