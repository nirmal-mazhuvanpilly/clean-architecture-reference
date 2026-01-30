import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';

part 'sample_request_create_state.freezed.dart';

@freezed
abstract class SampleRequestCreateState with _$SampleRequestCreateState {
  const factory SampleRequestCreateState({
    required SampleRequestCreateApiStatus<String?> createSampleRequest,
    required SampleRequestCreateApiStatus<List<AcademicYearEntity?>?>
    getAcademicYearData,
    required SampleRequestCreateApiStatus<
      (List<DependentsNameEntity?>?, String?)
    >
    getDependentsNameData,
    required SampleRequestCreateApiStatus<List<SemestersEntity?>?>
    getSemesterData,
    required SampleRequestCreateApiStatus<bool?> updateAcademicYearData,

    @Default(<String>[]) List<String> formIds,

    @Default(<String, SampleRequestFormStates>{})
    Map<String, SampleRequestFormStates> formsById,

    AcademicYearEntity? academicYear,
    String? requestID,
  }) = _SampleRequestCreateState;

  const SampleRequestCreateState._();

  factory SampleRequestCreateState.initial() {
    return const SampleRequestCreateState(
      createSampleRequest: SampleRequestCreateApiStatus.initial(),
      getAcademicYearData: SampleRequestCreateApiStatus.initial(),
      getDependentsNameData: SampleRequestCreateApiStatus.initial(),
      getSemesterData: SampleRequestCreateApiStatus.initial(),
      updateAcademicYearData: SampleRequestCreateApiStatus.initial(),
    );
  }

  UnmodifiableListView<String> get formsOrder => UnmodifiableListView(formIds);
}
