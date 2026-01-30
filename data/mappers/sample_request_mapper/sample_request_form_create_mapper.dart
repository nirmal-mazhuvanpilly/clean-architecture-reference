import 'dart:convert';
import 'dart:io';

import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';
import 'package:sample_allowances/src/utils/utils.dart';

extension NullableFileListBase64X on List<File>? {
  Future<List<String>> toBase64List() async {
    final files = this ?? <File>[];
    return Future.wait(
      files.map((file) async {
        final bytes = await file.readAsBytes();
        return base64Encode(bytes);
      }),
    );
  }
}

extension SampleRequestFormStatesToEntityMapper
    on SampleRequestFormStates {
  Future<SampleRequestDependentEntity> toEntity({
    required String choosed,
    required String academicYear,
  }) async {
    return SampleRequestDependentEntity(
      requestID: dependentsName?.requestId ?? '',
      universityName: universityName ?? '',
      amount: JsonConverters.toInt(invoiceAmount ?? '') ?? 0,
      choosed: choosed,
      dependentsName: dependentsName?.name ?? '',
      partyNumber: dependentsName?.partyNumber ?? '',
      invoiceNum: invoiceNumber ?? '',
      semesters: semester?.value ?? '',
      classNumber: JsonConverters.toInt(classNumber ?? '') ?? 0,
      academicYear: academicYear,
      attachments: attachments ?? [],
    );
  }
}

extension SampleRequestCreateStateToEntityMapper
    on SampleRequestCreateState {
  Future<SampleRequestCreateFormEntity> toEntity({
    required String choosed,
  }) async {
    final year = academicYear?.academicYear ?? '';

    final forms = formIds
        .map((id) => formsById[id])
        .whereType<SampleRequestFormStates>()
        .toList(growable: false);

    final dependents = await Future.wait(
      forms.map(
        (form) => form.toEntity(
          choosed: choosed,
          academicYear: year,
        ),
      ),
    );

    return SampleRequestCreateFormEntity(dependents: dependents);
  }
}
