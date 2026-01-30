import 'package:sample_allowances/src/dependencies.dart';
import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_allowances_providers.g.dart';

/// ✅ REMOTE DATA SOURCE
@riverpod
SampleAllowancesRemoteDataSource sampleAllowancesRemoteDataSource(
  Ref ref,
) {
  final networkServicesAsync = ref.read(networkServicesProvider);

  if (networkServicesAsync is AsyncData<BaseNetWorkServices>) {
    return SampleAllowancesRemoteDataSourceImpl(
      netWorkServices: networkServicesAsync.value,
    );
  } else {
    throw Exception('NetworkServices not initialized yet');
  }
}

/// ✅ REPOSITORY
@riverpod
SampleAllowancesRepository sampleAllowancesRepository(Ref ref) {
  return SampleAllowancesRepositoryImpl(
    ref.read(sampleAllowancesRemoteDataSourceProvider),
  );
}

/// ✅ USE CASE: GET SAMPLE DETAILS DATA
@riverpod
GetSampleAllowancesDetailsData getSampleDetailsData(Ref ref) {
  return GetSampleAllowancesDetailsData(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE: GET SAMPLE ALLOWANCES DATA
@riverpod
GetSampleAllowancesData getSampleAllowancesData(Ref ref) {
  return GetSampleAllowancesData(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE: CREATE SAMPLE REQUEST
@riverpod
CreateSampleRequest createSampleRequest(Ref ref) {
  return CreateSampleRequest(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE:GET ACADEMIC YEAR DATA
@riverpod
GetAcademicYearData getAcademicYearData(Ref ref) {
  return GetAcademicYearData(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE:GET DEPENDENTS NAME DATA
@riverpod
GetDependentsNameData getDependentsNameData(Ref ref) {
  return GetDependentsNameData(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE: UPDATE SAMPLE REQUEST
@riverpod
UpdateSampleRequest updateSampleRequest(Ref ref) {
  return UpdateSampleRequest(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE: DELETE ATTACHMENT DATA
@riverpod
DeleteAttachmentData deleteAttachmentData(Ref ref) {
  return DeleteAttachmentData(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE: UPDATE ACADEMIC YEAR
@riverpod
UpdateAcademicYear updateAcademicYear(Ref ref) {
  return UpdateAcademicYear(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}

/// ✅ USE CASE: DELETE DEPENDENT
@riverpod
DeleteDependent deleteDependent(Ref ref) {
  return DeleteDependent(
    ref.read(sampleAllowancesRepositoryProvider),
  );
}
