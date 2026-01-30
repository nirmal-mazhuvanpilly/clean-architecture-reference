import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';

part 'sample_request_form_states.freezed.dart';

@freezed
abstract class SampleRequestFormStates with _$SampleRequestFormStates {
  const factory SampleRequestFormStates({
    required String formId,
    // ---------- Form values ----------
    DependentsNameEntity? dependentsName,
    String? universityName,
    String? classNumber,
    SemestersEntity? semester,
    String? deservedAmount,
    String? paidAmountReserved,
    String? invoiceAmount,
    String? invoiceNumber,
    List<File>? attachments,
    // ---------- Form Errors ----------
    SampleRequestFormErrors? errors,
  }) = _SampleRequestFormStates;

  factory SampleRequestFormStates.initial(String id) =>
      SampleRequestFormStates(formId: id);

  const SampleRequestFormStates._();
}
