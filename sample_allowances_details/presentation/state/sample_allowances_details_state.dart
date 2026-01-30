import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/state/university_allowances_details_states.dart';

part 'sample_allowances_details_state.freezed.dart';

@freezed
abstract class SampleAllowancesDetailsState
    with _$SampleAllowancesDetailsState {
  const factory SampleAllowancesDetailsState({
    required SampleAllowancesDetailsApiStatus<
      SampleAllowancesDetailsContainerEntity
    >
    sampleDetailsData,
  }) = _SampleAllowancesDetailsState;

  factory SampleAllowancesDetailsState.initial() =>
      const SampleAllowancesDetailsState(
        sampleDetailsData:
            SampleAllowancesDetailsApiStatus<
              SampleAllowancesDetailsContainerEntity
            >.initial(),
      );
}
