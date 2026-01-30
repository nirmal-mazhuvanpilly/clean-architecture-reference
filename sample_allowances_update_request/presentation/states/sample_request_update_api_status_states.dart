import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_request_update_api_status_states.freezed.dart';

@freezed
sealed class SampleRequestUpdateApiStatus<T>
    with _$SampleRequestUpdateApiStatus<T> {
  const factory SampleRequestUpdateApiStatus.initial() = _Initial;

  const factory SampleRequestUpdateApiStatus.loading() = _Loading;

  const factory SampleRequestUpdateApiStatus.success(T data) = _Success<T>;

  const factory SampleRequestUpdateApiStatus.error(String message) = _Error;

  const factory SampleRequestUpdateApiStatus.noInternet() = _NoInternet;
}
