import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_allowances_api_status_states.freezed.dart';

@freezed
class SampleAllowancesApiStatus<T> with _$SampleAllowancesApiStatus<T> {
  const factory SampleAllowancesApiStatus.initial() = _Initial;

  const factory SampleAllowancesApiStatus.loading() = _Loading;

  const factory SampleAllowancesApiStatus.success(T data) = _Success<T>;

  const factory SampleAllowancesApiStatus.error(String message) = _Error;

  const factory SampleAllowancesApiStatus.noInternet() = _NoInternet;
}
