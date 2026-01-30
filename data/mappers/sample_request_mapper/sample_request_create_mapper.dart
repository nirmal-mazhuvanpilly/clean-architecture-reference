import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

extension AcademicYearMapper on AcademicYearDataModel {
  List<AcademicYearEntity> toEntityList() {
    return (data ?? [])
        .whereType<Academics>()
        .map(
          (model) => AcademicYearEntity(
            id: model.dataAreaId,
            grade: model.grade,
            academicYear: model.academicYear,
            sampleAmount: model.sampleAmount,
          ),
        )
        .toList(growable: false);
  }
}

extension DependentsNameMapper on DependentsNameDataModel {
  List<DependentsNameEntity> toEntityList() {
    if (data?.dependents == null) {
      return [];
    }
    return data!.dependents!
        .map(
          (dependent) => DependentsNameEntity(
            requestId: data?.requestId,
            name: dependent.name,
            partyNumber: dependent.partyNumber,
            deservedAmount: dependent.deservedAmount,
          ),
        )
        .toList();
  }
}

extension CreateUniversityRequestMapper on CreateUniversityRequestDataModel {
  bool toEntity() {
    return isSucceeded ?? false;
  }
}

extension UpdateUniversityRequestMapper on UpdateUniversityRequestDataModel {
  bool toEntity() {
    return isSucceeded ?? false;
  }
}
