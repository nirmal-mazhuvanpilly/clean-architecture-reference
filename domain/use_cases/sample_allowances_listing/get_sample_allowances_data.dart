import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

class GetSampleAllowancesData {
  GetSampleAllowancesData(this.repository);

  final SampleAllowancesRepository repository;

  Future<Either<ResponseError, SampleAllowancesListingEntity?>> call({
    required SampleAllowancesListingParams params,
  }) {
    return repository.getSampleAllowancesData(params: params);
  }
}
