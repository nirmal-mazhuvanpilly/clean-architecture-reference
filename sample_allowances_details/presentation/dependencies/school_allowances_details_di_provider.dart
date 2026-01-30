import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/providers/sample_allowances_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'university_allowances_details_di_provider.g.dart';

class SampleAllowancesDetailsDI {
  SampleAllowancesDetailsDI({required this.getUniversityDetailsData});

  final GetSampleAllowancesDetailsData getUniversityDetailsData;
}

@riverpod
SampleAllowancesDetailsDI universityDetailsDI(Ref ref) {
  final repo = ref.read(sampleAllowancesRepositoryProvider);
  return SampleAllowancesDetailsDI(
    getUniversityDetailsData: GetSampleAllowancesDetailsData(repo),
  );
}
