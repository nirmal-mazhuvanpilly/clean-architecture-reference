import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/entities/sample_allowance_listing/sample_allowances_listing_entity.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/entities/sample_allowance_listing/sample_allowances_listing_params.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/dependencies/sample_allowances_di_provider.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/state/states.dart';
import 'package:sample_allowances/src/internals/internals.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_allowances_view_model.g.dart';

@riverpod
class SampleAllowancesViewModel extends _$SampleAllowancesViewModel
    with DebounceMixin {
  /// Request counter to track the latest request and ignore stale responses
  int _currentRequestCount = 0;

  @override
  SampleAllowancesState build() {
    _loadInitialData();
    ref.onDispose(
      cancelDebounce,
    );
    return SampleAllowancesState.initial();
  }

  void _loadInitialData() {
    SchedulerBinding.instance.addPostFrameCallback(
      (timeStamp) {
        unawaited(loadInitial());
      },
    );
  }

  /// Initial load
  Future<void> loadInitial() async {
    state = state.copyWith(
      sampleAllowancesData: const SampleAllowancesApiStatus.loading(),
      currentPage: 1,
      hasMore: true,
    );
    await getSampleAllowancesData(
      page: 1,
      isInitial: true,
    );
  }

  /// Load next page
  Future<void> loadMore() async {
    if (!state.hasMore || state.isPaginating) return;
    state = state.copyWith(isPaginating: true);
    await getSampleAllowancesData(
      page: state.currentPage + 1,
      isInitial: false,
    );
  }

  void applyFilter(String status) {
    state = state.copyWith(selectedStatus: status);
    unawaited(loadInitial());
  }

  void onChanged(String value) {
    debounce(
      /// Method name that is unique to this debounce
      key: 'debounce',
      action: () {
        state = state.copyWith(searchValue: value);
        unawaited(loadInitial());
      },
    );
  }

  Future<void> getSampleAllowancesData({
    required int page,
    required bool isInitial,
  }) async {
    /// Capture request count at the start - increment to mark this as the latest request
    final requestCount = ++_currentRequestCount;

    final di = ref.read(sampleAllowancesDIProvider);
    try {
      final user = await di.getSampleAllowancesData(
        params: SampleAllowancesListingParams(
          pageNumber: page,
          status: state.selectedStatus,
          searchValue: state.searchValue,
        ),
      );

      // Check if this request count is still the latest - ignore stale responses
      if (requestCount != _currentRequestCount) return;
      user.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          if (isInitial) {
            if (value.key == ApiErrorTypes.noInternet) {
              state = state.copyWith(
                sampleAllowancesData:
                    const SampleAllowancesApiStatus.noInternet(),
              );
            } else {
              state = state.copyWith(
                sampleAllowancesData: SampleAllowancesApiStatus.error(
                  value.message ?? '',
                ),
              );
            }
          } else {
            state = state.copyWith(isPaginating: false);
          }
        },
        ifRight: (SampleAllowancesListingEntity? value) {
          if (!ref.mounted) return;
          final existingItems =
              state.sampleAllowancesData.whenOrNull(
                success: (items) => items?.data ?? [],
              ) ??
              [];
          final merged = [...existingItems, ...?value?.data];
          state = state.copyWith(
            sampleAllowancesData: isInitial
                ? SampleAllowancesApiStatus.success(
                    value,
                  )
                : SampleAllowancesApiStatus.success(
                    value!.copyWith(data: merged),
                  ),
            currentPage: page,
            hasMore: value?.data?.isNotEmpty ?? false,
            isPaginating: false,
          );
        },
      );
    } on Exception catch (e) {
      // Check if this request is still the latest before handling error
      if (requestCount != _currentRequestCount) return;
      if (!ref.mounted) return;
      if (isInitial) {
        state = state.copyWith(
          sampleAllowancesData: SampleAllowancesApiStatus.error(
            _mapError(e),
          ),
        );
      } else {
        state = state.copyWith(isPaginating: false);
      }
    } catch (_) {
      // Check if this request is still the latest before handling error
      if (requestCount != _currentRequestCount) return;
      if (!ref.mounted) return;
      if (isInitial) {
        state = state.copyWith(
          sampleAllowancesData: const SampleAllowancesApiStatus.error(
            'Something went wrong. Please try again.',
          ),
        );
      } else {
        state = state.copyWith(isPaginating: false);
      }
    }
  }

  String _mapError(Exception e) {
    return e.toString().replaceFirst('Exception: ', '');
  }
}
