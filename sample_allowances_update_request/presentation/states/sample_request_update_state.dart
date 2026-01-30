import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';

part 'sample_request_update_state.freezed.dart';

@freezed
abstract class SampleRequestUpdateState with _$SampleRequestUpdateState {
  const factory SampleRequestUpdateState({
    required SampleRequestUpdateApiStatus<String?> updateSampleRequest,
    required SampleRequestUpdateApiStatus<List<AcademicYearEntity?>?>
    getAcademicYearData,
    required SampleRequestUpdateApiStatus<
      (List<DependentsNameEntity?>?, String?)
    >
    getDependentsNameData,
    required SampleRequestUpdateApiStatus<List<SemestersEntity?>?>
    getSemesterData,
    required SampleRequestUpdateApiStatus<
      SampleAllowancesDetailsContainerEntity?
    >
    getSampleDetailsData,
    required SampleRequestUpdateApiStatus<bool?> updateAcademicYearData,

    required SampleRequestUpdateApiStatus<bool?> deleteAttachmentData,

    required SampleRequestUpdateApiStatus<bool?> deleteDependentsData,

    @Default(<String>[]) List<String> formIds,

    @Default(<String, SampleRequestUpdateFormStates>{})
    Map<String, SampleRequestUpdateFormStates> formsById,

    AcademicYearEntity? academicYear,
    String? requestId,
  }) = _SampleUpdateRequestCreateState;

  const SampleRequestUpdateState._();

  factory SampleRequestUpdateState.initial() {
    return const SampleRequestUpdateState(
      updateSampleRequest: SampleRequestUpdateApiStatus.initial(),
      getAcademicYearData: SampleRequestUpdateApiStatus.initial(),
      getDependentsNameData: SampleRequestUpdateApiStatus.initial(),
      getSemesterData: SampleRequestUpdateApiStatus.initial(),
      getSampleDetailsData: SampleRequestUpdateApiStatus.initial(),
      updateAcademicYearData: SampleRequestUpdateApiStatus.initial(),
      deleteAttachmentData: SampleRequestUpdateApiStatus.initial(),
      deleteDependentsData: SampleRequestUpdateApiStatus.initial(),
    );
  }

  UnmodifiableListView<String> get formsOrder => UnmodifiableListView(formIds);
}
