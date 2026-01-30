import 'package:sample_allowances/src/features/sample_allowances/domain/use_cases/sample_allowances_listing/get_sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/providers/sample_allowances_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_allowances_di_provider.g.dart';

class SampleAllowancesDI {
  SampleAllowancesDI({required this.getSampleAllowancesData});

  final GetSampleAllowancesData getSampleAllowancesData;
}

@riverpod
SampleAllowancesDI sampleAllowancesDI(Ref ref) {
  final repo = ref.read(sampleAllowancesRepositoryProvider);

  return SampleAllowancesDI(
    getSampleAllowancesData: GetSampleAllowancesData(repo),
  );
}
