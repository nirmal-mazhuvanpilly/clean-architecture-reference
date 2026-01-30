import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

class SampleAllowancesDetailsContainerEntity {
  const SampleAllowancesDetailsContainerEntity({
    this.allowance,
    this.dependents,
  });

  final SampleAllowancesDetailsEntity? allowance;
  final List<SampleAllowancesDetailsDependentsEntity>? dependents;
}
