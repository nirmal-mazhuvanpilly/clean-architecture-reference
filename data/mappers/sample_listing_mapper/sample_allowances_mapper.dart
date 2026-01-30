import 'package:sample_allowances/src/features/sample_allowances/data/sample_allowances_data.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

extension SampleAllowancesListMapper on SampleAllowancesData {
  SampleAllowancesListingEntity toEntity() {
    return SampleAllowancesListingEntity(
      pageNumber: pageNumber,
      pageSize: pageSize,
      totalPages: totalPages,
      totalRecords: totalRecords,
      data: data?.map((e) => e.toEntity()).toList(),
    );
  }
}

extension SampleAllowancesMapper on SampleAllowances {
  SampleAllowancesEntity toEntity() {
    return SampleAllowancesEntity(
      requestId: requestId,
      date: date,
      academicYear: academicYear,
      workflowState: workflowState,
    );
  }
}
