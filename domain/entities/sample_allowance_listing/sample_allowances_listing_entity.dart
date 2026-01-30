import 'package:sample_allowances/src/features/sample_allowances/domain/entities/sample_allowance_listing/sample_allowances_entity.dart';

class SampleAllowancesListingEntity {
  SampleAllowancesListingEntity({
    this.pageNumber,
    this.pageSize,
    this.totalPages,
    this.totalRecords,
    this.data,
  });

  final int? pageNumber;
  final int? pageSize;
  final int? totalPages;
  final int? totalRecords;
  final List<SampleAllowancesEntity>? data;

  SampleAllowancesListingEntity copyWith({
    int? pageNumber,
    int? pageSize,
    int? totalPages,
    int? totalRecords,
    List<SampleAllowancesEntity>? data,
  }) {
    return SampleAllowancesListingEntity(
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      totalPages: totalPages ?? this.totalPages,
      totalRecords: totalRecords ?? this.totalRecords,
      data: data ?? this.data,
    );
  }
}
