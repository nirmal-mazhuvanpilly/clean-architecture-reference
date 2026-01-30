import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

mixin SampleAllowancesRemoteDataSource {
  Future<Either<ResponseError, SampleAllowancesDetailsRecordData?>>
  getSampleDetailsData(
    String requestId,
  );

  Future<Either<ResponseError, SampleAllowancesData?>>
  getSampleAllowancesData({
    required SampleAllowancesListingParams params,
  });

  Future<Either<ResponseError, AcademicYearDataModel?>> getAcademicYearData();

  Future<Either<ResponseError, DependentsNameDataModel?>> getDependentsNameData(
    GetDependentsEntity params,
  );

  Future<Either<ResponseError, CreateUniversityRequestDataModel?>>
  createSampleRequest(
    SampleRequestCreateFormEntity createSampleRequestForm,
  );

  Future<Either<ResponseError, UpdateUniversityRequestDataModel?>>
  updateSampleRequest(
    SampleRequestUpdateFormEntity updateSampleRequestForm,
  );

  Future<Either<ResponseError, DeleteAttachmentDataModel?>>
  deleteSampleRequestAttachment(
    SampleDeleteAttachmentEntity attachmentParam,
  );

  Future<Either<ResponseError, UpdateAcademicYearDataModel?>>
  updateAcademicYear(
    UpdateAcademicYearEntity params,
  );

  Future<Either<ResponseError, DeleteDependentDataModel?>> deleteDependent(
    DeleteDependentEntity params,
  );
}
