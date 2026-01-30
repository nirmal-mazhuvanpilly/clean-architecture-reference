import 'package:dart_either/dart_either.dart';
import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/internals.dart';

class SampleAllowancesRemoteDataSourceImpl
    implements SampleAllowancesRemoteDataSource {
  SampleAllowancesRemoteDataSourceImpl({
    required this.netWorkServices,
  });

  final BaseNetWorkServices netWorkServices;

  @override
  Future<Either<ResponseError, SampleAllowancesDetailsRecordData?>>
  getSampleDetailsData(
    String requestId,
  ) async {
    return netWorkServices
        .safe(
          netWorkServices.getRequest(
            endPoint: ApiConstants.sampleAllowancesDetails,
            queryParameters: {'requestId': requestId},
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return SampleAllowancesDetailsRecordData.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, SampleAllowancesData?>>
  getSampleAllowancesData({
    required SampleAllowancesListingParams params,
  }) async {
    return netWorkServices
        .safe(
          netWorkServices.postRequest(
            endPoint: ApiConstants.sampleAllowancesListing,
            parameters: {
              'searchValue': params.searchValue,
              'sortDirection': 'desc',
              'pageSize': params.pageSize,
              'pageNumber': params.pageNumber,
              'status': params.status,
            },
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return SampleAllowancesData.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, CreateUniversityRequestDataModel?>>
  createSampleRequest(
    SampleRequestCreateFormEntity createSampleRequestForm,
  ) async {
    final parameters = await createSampleRequestForm.toJsonWithAttachments();
    return netWorkServices
        .safe(
          netWorkServices.postRequest(
            endPoint: ApiConstants.sampleAllowancesCreateRequest,
            parameters: parameters,
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return CreateUniversityRequestDataModel.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, AcademicYearDataModel?>> getAcademicYearData() {
    return netWorkServices
        .safe(
          netWorkServices.getRequest(
            endPoint: ApiConstants.sampleAllowancesGetAcademicYears,
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return AcademicYearDataModel.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, DependentsNameDataModel?>> getDependentsNameData(
    GetDependentsEntity params,
  ) {
    return netWorkServices
        .safe(
          netWorkServices.getRequest(
            endPoint: ApiConstants.sampleAllowancesGetDependents,
            queryParameters: params.toJson(),
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return DependentsNameDataModel.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, UpdateUniversityRequestDataModel?>>
  updateSampleRequest(
    SampleRequestUpdateFormEntity updateSampleRequestForm,
  ) async {
    final parameters = await updateSampleRequestForm.toJsonWithAttachments();
    return netWorkServices
        .safe(
          netWorkServices.postRequest(
            endPoint: ApiConstants.sampleAllowancesUpdateRequest,
            parameters: parameters,
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return UpdateUniversityRequestDataModel.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, DeleteAttachmentDataModel?>>
  deleteSampleRequestAttachment(
    SampleDeleteAttachmentEntity attachmentParam,
  ) async {
    return netWorkServices
        .safe(
          netWorkServices.postRequest(
            endPoint: ApiConstants.sampleAllowancesDeleteAttachment,
            parameters: attachmentParam.toJson(),
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return DeleteAttachmentDataModel.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, UpdateAcademicYearDataModel?>>
  updateAcademicYear(UpdateAcademicYearEntity params) {
    return netWorkServices
        .safe(
          netWorkServices.postRequest(
            endPoint: ApiConstants.sampleAllowancesUpdateAcademicYear,
            parameters: params.toJson(),
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return UpdateAcademicYearDataModel.fromJson(data);
            }
            return null;
          },
        );
  }

  @override
  Future<Either<ResponseError, DeleteDependentDataModel?>> deleteDependent(
    DeleteDependentEntity params,
  ) {
    return netWorkServices
        .safe(
          netWorkServices.postRequest(
            endPoint: ApiConstants.sampleAllowancesDeleteDependent,
            parameters: params.toJson(),
          ),
        )
        .thenFlatMapEither(netWorkServices.checkHttpStatus)
        .thenFlatMapEither(netWorkServices.parseJson)
        .thenMapEither(
          (data) {
            if (data is Map<String, dynamic>) {
              return DeleteDependentDataModel.fromJson(data);
            }
            return null;
          },
        );
  }
}
