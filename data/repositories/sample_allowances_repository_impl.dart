import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';

class SampleAllowancesRepositoryImpl
    implements SampleAllowancesRepository {
  SampleAllowancesRepositoryImpl(this.remote);

  final SampleAllowancesRemoteDataSource remote;

  @override
  Future<Either<ResponseError, SampleAllowancesDetailsContainerEntity?>>
  getSampleDetailsDetailsData(String requestId) async {
    final result = await remote.getSampleDetailsData(requestId);
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.toEntity());
      },
    );
  }

  @override
  Future<Either<ResponseError, SampleAllowancesListingEntity?>>
  getSampleAllowancesData({
    required SampleAllowancesListingParams params,
  }) async {
    final result = await remote.getSampleAllowancesData(params: params);
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.toEntity());
      },
    );
  }

  @override
  Future<Either<ResponseError, String?>> createSampleRequest(
    SampleRequestCreateFormEntity createSampleRequestForm,
  ) async {
    final result = await remote.createSampleRequest(
      createSampleRequestForm,
    );
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.data?.requestId);
      },
    );
  }

  @override
  Future<Either<ResponseError, List<AcademicYearEntity?>?>>
  getAcademicYearData() async {
    final result = await remote.getAcademicYearData();
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.toEntityList());
      },
    );
  }

  @override
  Future<Either<ResponseError, (List<DependentsNameEntity?>?, String?)>>
  getDependentsNameData(GetDependentsEntity params) async {
    final result = await remote.getDependentsNameData(params);
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right((value?.toEntityList(), value?.data?.requestId ?? ''));
      },
    );
  }

  @override
  Future<Either<ResponseError, String?>> updateSampleRequest(
    SampleRequestUpdateFormEntity updateSampleRequestForm,
  ) async {
    final result = await remote.updateSampleRequest(
      updateSampleRequestForm,
    );
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.data);
      },
    );
  }

  @override
  Future<Either<ResponseError, bool?>> deleteSampleRequestAttachment(
    SampleDeleteAttachmentEntity attachmentParam,
  ) async {
    final result = await remote.deleteSampleRequestAttachment(
      attachmentParam,
    );
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.isSucceeded);
      },
    );
  }

  @override
  Future<Either<ResponseError, bool?>> updateAcademicYear(
    UpdateAcademicYearEntity params,
  ) async {
    final result = await remote.updateAcademicYear(
      params,
    );
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.isSucceeded);
      },
    );
  }

  @override
  Future<Either<ResponseError, bool?>> deleteDependent(
    DeleteDependentEntity params,
  ) async {
    final result = await remote.deleteDependent(
      params,
    );
    return result.fold(
      ifLeft: (value) {
        return Left(value);
      },
      ifRight: (value) {
        return Right(value?.isSucceeded);
      },
    );
  }
}
