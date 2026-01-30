import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

mixin SampleAllowancesRepository {
  Future<Either<ResponseError, SampleAllowancesDetailsContainerEntity?>>
  getSampleDetailsDetailsData(
    String requestId,
  );

  Future<Either<ResponseError, SampleAllowancesListingEntity?>>
  getSampleAllowancesData({
    required SampleAllowancesListingParams params,
  });

  Future<Either<ResponseError, List<AcademicYearEntity?>?>>
  getAcademicYearData();

  Future<Either<ResponseError, (List<DependentsNameEntity?>?, String?)>>
  getDependentsNameData(GetDependentsEntity params);

  Future<Either<ResponseError, String?>> createSampleRequest(
    SampleRequestCreateFormEntity createSampleRequestForm,
  );

  Future<Either<ResponseError, String?>> updateSampleRequest(
    SampleRequestUpdateFormEntity updateSampleRequestForm,
  );

  Future<Either<ResponseError, bool?>> deleteSampleRequestAttachment(
    SampleDeleteAttachmentEntity attachmentParam,
  );

  Future<Either<ResponseError, bool?>> updateAcademicYear(
    UpdateAcademicYearEntity params,
  );

  Future<Either<ResponseError, bool?>> deleteDependent(
    DeleteDependentEntity params,
  );
}
