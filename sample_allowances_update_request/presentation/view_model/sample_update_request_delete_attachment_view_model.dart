/// ViewModel for handling attachment deletion in sample allowance update requests.
///
/// This file contains the [SampleUpdateRequestDeleteAttachmentViewModel] class,
/// which manages the state and logic for deleting attachments from sample
/// allowance update requests.
///
/// {@category Sample Allowances}
/// {@category ViewModels}
library;

import 'dart:ui';

import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/dependencies/sample_update_request_create_di_provider.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/internals/clients/clients.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sample_update_request_delete_attachment_view_model.g.dart';

/// A Riverpod-based ViewModel that manages the deletion of attachments
/// from sample allowance update requests.
///
/// This ViewModel is a family provider, meaning each instance is uniquely
/// identified by a [documentId]. It handles the API communication for
/// deleting attachments and manages the associated loading, success, and
/// error states.
///
/// ## Usage
///
/// ```dart
/// // Read the provider for a specific document
/// final deleteViewModel = ref.read(
///   sampleUpdateRequestDeleteAttachmentViewModelProvider(documentId).notifier,
/// );
///
/// // Delete the attachment
/// final success = await deleteViewModel.deleteAttachment(
///   requestId,
///   onSuccess: () => print('Deleted successfully'),
///   onError: (message) => print('Error: $message'),
/// );
/// ```
///
/// ## State Management
///
/// The ViewModel exposes a [SampleRequestUpdateApiStatus] state that can be:
/// - `initial`: Before any deletion attempt
/// - `loading`: While the deletion is in progress
/// - `success`: When the deletion completes successfully
/// - `error`: When the deletion fails with an error message
///
/// See also:
/// - [SampleUpdateRequestCreateDI] for the dependency injection container
/// - [SampleDeleteAttachmentEntity] for the deletion request entity
/// - [SampleRequestUpdateApiStatus] for the state representation
@riverpod
class SampleUpdateRequestDeleteAttachmentViewModel
    extends _$SampleUpdateRequestDeleteAttachmentViewModel {
  /// The dependency injection container providing access to the deletion service.
  ///
  /// This is lazily initialized from the [sampleUpdateRequestCreateDIProvider].
  late final SampleUpdateRequestCreateDI di = ref.read(
    sampleUpdateRequestCreateDIProvider,
  );

  /// Builds the initial state for this ViewModel.
  ///
  /// The [documentId] parameter uniquely identifies the attachment to be
  /// managed by this ViewModel instance.
  ///
  /// Returns an initial [SampleRequestUpdateApiStatus] state.
  @override
  SampleRequestUpdateApiStatus<bool?> build(String documentId) {
    return const SampleRequestUpdateApiStatus.initial();
  }

  /// Deletes an attachment from a sample allowance update request.
  ///
  /// This method handles the complete deletion flow including:
  /// - Setting the loading state
  /// - Making the API call to delete the attachment
  /// - Handling success and error responses
  /// - Invoking the appropriate callbacks
  ///
  /// ## Parameters
  ///
  /// - [requestId]: The ID of the sample allowance request that contains
  ///   the attachment. Can be `null` if the request hasn't been submitted yet.
  /// - [onError]: Optional callback invoked when the deletion fails.
  ///   Receives the error message as a parameter.
  /// - [onSuccess]: Optional callback invoked when the deletion succeeds.
  /// - [onStateChanged]: Optional callback invoked whenever the state changes.
  ///   Useful for listening to state transitions outside of the Riverpod system.
  ///
  /// ## Returns
  ///
  /// Returns `true` if the deletion was successful, `false` otherwise.
  ///
  /// ## Error Handling
  ///
  /// The method handles three types of errors:
  /// 1. **API errors**: Returned as [ResponseError] from the service layer.
  /// 2. **Exceptions**: Caught and mapped using [_mapError].
  /// 3. **Unknown errors**: Caught with a generic error message.
  ///
  /// ## Example
  ///
  /// ```dart
  /// final success = await viewModel.deleteAttachment(
  ///   'request-123',
  ///   onSuccess: () {
  ///     ScaffoldMessenger.of(context).showSnackBar(
  ///       const SnackBar(content: Text('Attachment deleted')),
  ///     );
  ///   },
  ///   onError: (message) {
  ///     ScaffoldMessenger.of(context).showSnackBar(
  ///       SnackBar(content: Text('Error: $message')),
  ///     );
  ///   },
  /// );
  /// ```
  Future<bool> deleteAttachment(
    String? requestId, {
    void Function(String message)? onError,
    VoidCallback? onSuccess,
    void Function(SampleRequestUpdateApiStatus<bool?> state)? onStateChanged,
  }) async {
    final di = ref.read(sampleUpdateRequestCreateDIProvider);

    state = const SampleRequestUpdateApiStatus.loading();
    onStateChanged?.call(state);
    try {
      final result = await di.deleteAttachmentData(
        SampleDeleteAttachmentEntity(
          requestId: requestId,
          requestType: 'Sample Request',
          documentID: documentId,
        ),
      );

      if (!ref.mounted) return false;

      return result.fold(
        ifLeft: (ResponseError value) {
          if (!ref.mounted) return false;
          state = SampleRequestUpdateApiStatus.error(
            value.message ?? '',
          );
          onStateChanged?.call(state);
          onError?.call(value.message ?? '');
          return false;
        },
        ifRight: (bool? value) {
          if (!ref.mounted) return false;
          final success = value ?? false;
          state = SampleRequestUpdateApiStatus.success(success);
          onStateChanged?.call(state);
          onSuccess?.call();
          return success;
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return false;
      state = SampleRequestUpdateApiStatus.error(_mapError(e));
      onStateChanged?.call(state);
      onError?.call(_mapError(e));
      return false;
    } catch (_) {
      if (!ref.mounted) return false;
      state = const SampleRequestUpdateApiStatus.error(
        'Something went wrong. Please try again.',
      );
      onStateChanged?.call(state);
      onError?.call('Something went wrong. Please try again.');
      return false;
    }
  }

  /// Maps an exception to a user-friendly error message.
  ///
  /// This method converts an [Exception] to a string representation
  /// for display in the UI or for logging purposes.
  ///
  /// [e] The exception to map to an error message.
  ///
  /// Returns a string representation of the exception.
  String _mapError(Exception e) {
    // Use your existing error mapper logic here
    return e.toString();
  }
}
