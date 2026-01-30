import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/utils/utils.dart';

extension SampleRequestUpdateFormStatesToEntityMapper
    on SampleRequestUpdateFormStates {
  Future<SampleRequestUpdateDependentEntity> toEntity({
    required String academicYear,
  }) async {
    return SampleRequestUpdateDependentEntity(
      requestID: dependentsName?.requestId ?? '',
      universityName: universityName ?? '',
      invoiceAmount: JsonConverters.toInt(invoiceAmount ?? '') ?? 0,
      deservedAmount: JsonConverters.toInt(deservedAmount ?? '') ?? 0,
      dependentsName: dependentsName?.name ?? '',
      partyNumber: dependentsName?.partyNumber ?? '',
      invoiceNum: invoiceNumber ?? '',
      semesters: semester?.value ?? '',
      classNumber: JsonConverters.toInt(classNumber ?? '') ?? 0,
      academicYear: academicYear,
      attachments: attachments ?? [],
      newAttachments: newAttachments ?? [],
    );
  }
}

extension SampleRequestUpdateStateToEntityMapper
    on SampleRequestUpdateState {
  Future<SampleRequestUpdateFormEntity> toEntity() async {
    final year = academicYear?.academicYear ?? '';

    final forms = formIds
        .map((id) => formsById[id])
        .whereType<SampleRequestUpdateFormStates>()
        .toList(growable: false);

    final dependents = await Future.wait(
      forms.map(
        (form) => form.toEntity(
          academicYear: year,
        ),
      ),
    );

    return SampleRequestUpdateFormEntity(dependents: dependents);
  }
}

extension SampleRequestUpdateFormStatesDeleteMapper
    on SampleRequestUpdateFormStates {
  DeleteDependentEntity toDeleteEntity() {
    return DeleteDependentEntity(
      requestID: requestID,
      partyNumber: partyNumber,
      semesters: initialSemester?.value,
      invoiceNum: initialInvoiceNumber,
      dataAreaId: dataAreaId,
    );
  }
}
