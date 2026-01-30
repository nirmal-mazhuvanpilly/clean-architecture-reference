import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_allowances_details_api_status_states.freezed.dart';

@freezed
sealed class SampleAllowancesDetailsApiStatus<T>
    with _$SampleAllowancesDetailsApiStatus<T> {
  const factory SampleAllowancesDetailsApiStatus.initial() = _Initial;

  const factory SampleAllowancesDetailsApiStatus.loading() = _Loading;

  const factory SampleAllowancesDetailsApiStatus.success(T data) =
      _Success<T>;

  const factory SampleAllowancesDetailsApiStatus.error(String message) =
      _Error;

  const factory SampleAllowancesDetailsApiStatus.noInternet() = _NoInternet;
}
