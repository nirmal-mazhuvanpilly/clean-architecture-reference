import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/state/states.dart';

part 'sample_allowances_state.freezed.dart';

@freezed
abstract class SampleAllowancesState with _$SampleAllowancesState {
  const factory SampleAllowancesState({
    required SampleAllowancesApiStatus<SampleAllowancesListingEntity?>
    sampleAllowancesData,
    required int currentPage,
    required bool isPaginating,
    required bool hasMore,
    required String searchValue,
    required String selectedStatus,
  }) = _SampleAllowancesState;

  factory SampleAllowancesState.initial() => const SampleAllowancesState(
    sampleAllowancesData:
        SampleAllowancesApiStatus<
          SampleAllowancesListingEntity?
        >.initial(),
    isPaginating: false,
    hasMore: true,
    currentPage: 1,
    searchValue: '',
    selectedStatus: '',
  );
}
