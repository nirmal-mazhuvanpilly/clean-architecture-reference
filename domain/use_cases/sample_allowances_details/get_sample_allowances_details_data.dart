import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

class GetSampleAllowancesDetailsData {
  GetSampleAllowancesDetailsData(this.repository);

  final SampleAllowancesRepository repository;

  Future<Either<ResponseError, SampleAllowancesDetailsContainerEntity?>>
  call(
    String requestId,
  ) {
    return repository.getSampleDetailsDetailsData(requestId);
  }
}
