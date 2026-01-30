import 'dart:async';
import 'dart:developer';

import 'package:flutter/scheduler.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/dependencies/university_allowances_details_di_provider.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/state/university_allowances_details_states.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_allowances_details_view_model.g.dart';

@riverpod
class SampleAllowancesDetailsViewModel
    extends _$SampleAllowancesDetailsViewModel {
  @override
  SampleAllowancesDetailsState build(String? requestId) {
    _loadInitialData();
    return SampleAllowancesDetailsState.initial();
  }

  void _loadInitialData() {
    SchedulerBinding.instance.addPostFrameCallback(
      (_) async {
        unawaited(_loadInitial(requestId));
      },
    );
  }

  Future<void> _loadInitial(String? requestId) async {
    await getSampleDetailsData(requestId ?? '');
  }

  Future<void> getSampleDetailsData(String requestId) async {
    final di = ref.read(universityDetailsDIProvider);
    state = state.copyWith(
      sampleDetailsData: const SampleAllowancesDetailsApiStatus.loading(),
    );
    try {
      final result = await di.getUniversityDetailsData(requestId);
      await result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return;
          if (value.key == ApiErrorTypes.noInternet) {
            state = state.copyWith(
              sampleDetailsData:
                  const SampleAllowancesDetailsApiStatus.noInternet(),
            );
          } else {
            state = state.copyWith(
              sampleDetailsData: SampleAllowancesDetailsApiStatus.error(
                value.message ?? '',
              ),
            );
          }
        },
        ifRight: (SampleAllowancesDetailsContainerEntity? value) {
          if (!ref.mounted) return;
          log(value.toString());
          state = state.copyWith(
            sampleDetailsData: SampleAllowancesDetailsApiStatus.success(
              value!,
            ),
          );
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        sampleDetailsData: SampleAllowancesDetailsApiStatus.error(
          _mapError(e),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        sampleDetailsData: const SampleAllowancesDetailsApiStatus.error(
          'Something went wrong. Please try again.',
        ),
      );
    }
  }

  String _mapError(Exception e) {
    return e.toString().replaceFirst('Exception: ', '');
  }
}
