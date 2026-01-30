import 'package:freezed_annotation/freezed_annotation.dart';

part 'sample_request_create_api_status_states.freezed.dart';

@freezed
sealed class SampleRequestCreateApiStatus<T>
    with _$SampleRequestCreateApiStatus<T> {
  const factory SampleRequestCreateApiStatus.initial() = _Initial;

  const factory SampleRequestCreateApiStatus.loading() = _Loading;

  const factory SampleRequestCreateApiStatus.success(T data) = _Success<T>;

  const factory SampleRequestCreateApiStatus.error(String message) = _Error;
}
