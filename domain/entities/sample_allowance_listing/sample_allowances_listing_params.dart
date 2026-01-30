class SampleAllowancesListingParams {
  const SampleAllowancesListingParams({
    this.searchValue = '',
    this.pageNumber = 1,
    this.pageSize = 10,
    this.status = '',
  });

  final String searchValue;
  final int pageNumber;
  final int pageSize;
  final String status;

  SampleAllowancesListingParams copyWith({
    String? searchValue,
    int? pageNumber,
    int? pageSize,
    String? status,
  }) {
    return SampleAllowancesListingParams(
      searchValue: searchValue ?? this.searchValue,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      status: status ?? this.status,
    );
  }
}
