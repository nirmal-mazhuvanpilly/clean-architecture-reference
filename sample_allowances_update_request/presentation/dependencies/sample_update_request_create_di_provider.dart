import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/providers/sample_allowances_providers.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/validator/sample_update_request_form_validator.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_update_request_create_di_provider.g.dart';

class SampleUpdateRequestCreateDI {
  SampleUpdateRequestCreateDI({
    required this.updateSampleRequest,
    required this.getAcademicYearData,
    required this.getDependentsNameData,
    required this.getUniversityDetailsData,
    required this.deleteAttachmentData,
    required this.attachmentFileService,
    required this.formService,
    required this.formValidationService,
    required this.updateAcademicYear,
    required this.deleteDependent,
    required this.formHashTrackerService,
  });

  final UpdateSampleRequest updateSampleRequest;
  final GetAcademicYearData getAcademicYearData;
  final GetDependentsNameData getDependentsNameData;
  final GetSampleAllowancesDetailsData getUniversityDetailsData;
  final DeleteAttachmentData deleteAttachmentData;
  final UpdateAcademicYear updateAcademicYear;
  final DeleteDependent deleteDependent;
  final AttachmentFileService attachmentFileService;
  final UpdateFormService formService;
  final FormValidationService formValidationService;
  final FormHashTrackerService formHashTrackerService;
}

@riverpod
SampleUpdateRequestCreateDI sampleUpdateRequestCreateDI(Ref ref) {
  final repo = ref.read(sampleAllowancesRepositoryProvider);
  return SampleUpdateRequestCreateDI(
    updateSampleRequest: UpdateSampleRequest(repo),
    getAcademicYearData: GetAcademicYearData(repo),
    getDependentsNameData: GetDependentsNameData(repo),
    getUniversityDetailsData: GetSampleAllowancesDetailsData(repo),
    deleteAttachmentData: DeleteAttachmentData(repo),
    updateAcademicYear: UpdateAcademicYear(repo),
    deleteDependent: DeleteDependent(repo),
    attachmentFileService: const AttachmentFileService(),
    formHashTrackerService: FormHashTrackerService(),
    formService: const UpdateFormService(),
    formValidationService: FormValidationService(
      formValidator: SampleUpdateRequestFormValidator(
        academicYearValidator: const CompositeValidator<AcademicYearEntity?>([
          RequiredValidator<AcademicYearEntity?>(),
        ]),
        dependentsNameValidator:
            const CompositeValidator<DependentsNameEntity?>([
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
        attachmentsValidator:
            const CompositeValidator<
              List<List<SampleDependenceAttachmentsEntity>>?
            >([
              RequiredValidator<
                List<List<SampleDependenceAttachmentsEntity>>?
              >(),
            ]),
      ),
    ),
  );
}
