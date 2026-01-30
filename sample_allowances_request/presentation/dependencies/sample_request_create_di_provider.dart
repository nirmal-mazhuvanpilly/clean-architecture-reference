import 'dart:io';

import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/providers/sample_allowances_providers.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/validator/sample_request_form_base_validator.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/validator/sample_request_form_validator.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_request_create_di_provider.g.dart';

class SampleRequestCreateDI {
  SampleRequestCreateDI({
    required this.createSampleRequest,
    required this.getAcademicYearData,
    required this.getDependentsNameData,
    required this.updateAcademicYear,
    required this.formValidator,
  });

  final CreateSampleRequest createSampleRequest;
  final GetAcademicYearData getAcademicYearData;
  final GetDependentsNameData getDependentsNameData;
  final UpdateAcademicYear updateAcademicYear;
  final SampleRequestFormBaseValidator<
    SampleRequestFormStates,
    SampleRequestFormErrors,
    SampleRequestCreateState
  >
  formValidator;
}

@riverpod
SampleRequestCreateDI sampleRequestCreateDI(Ref ref) {
  final repo = ref.read(sampleAllowancesRepositoryProvider);
  return SampleRequestCreateDI(
    createSampleRequest: CreateSampleRequest(repo),
    getAcademicYearData: GetAcademicYearData(repo),
    getDependentsNameData: GetDependentsNameData(repo),
    updateAcademicYear: UpdateAcademicYear(repo),
    formValidator: SampleRequestFormValidator(
      academicYearValidator: const CompositeValidator<AcademicYearEntity?>([
        RequiredValidator<AcademicYearEntity?>(),
      ]),
      dependentsNameValidator: const CompositeValidator<DependentsNameEntity?>([
        RequiredValidator<DependentsNameEntity?>(),
      ]),
      universityNameValidator: const CompositeValidator<String?>([
        RequiredValidator<String?>(),
        MinLengthValidator(1),
      ]),
      classNumberValidator: const CompositeValidator<String?>([
        RequiredValidator<String?>(),
        MinLengthValidator(1),
      ]),
      semestersValidator: const CompositeValidator<SemestersEntity?>([
        RequiredValidator<SemestersEntity?>(),
      ]),
      invoiceAmountValidator: const CompositeValidator<MaxInvoiceAmountArgs?>(
        [
          MaxInvoiceAmountValidator(),
        ],
      ),
      invoiceNumberValidator: const CompositeValidator<String?>([
        RequiredValidator<String?>(),
        MinLengthValidator(1),
      ]),
      attachmentsValidator: const CompositeValidator<List<File>?>([
        RequiredValidator<List<File>?>(),
      ]),
    ),
  );
}
