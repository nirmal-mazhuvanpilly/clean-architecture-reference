/// Service for tracking form state changes by comparing hash snapshots.
///
/// This file contains the [FormHashTrackerService] class, which provides
/// functionality to detect whether form data has been modified since it
/// was initially loaded, enabling features like unsaved changes warnings.
///
/// {@category Sample Allowances}
/// {@category ViewModels}
library;

import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';

/// A service that tracks form modifications by comparing hash snapshots.
///
/// This service maintains two internal data structures:
/// - [_initialFormHashes]: Stores the hash of each form's initial state
/// - [_dirtyFormIds]: Tracks which forms have been modified
///
/// ## How It Works
///
/// 1. When forms are loaded from the API, call [captureInitialSnapshot]
///    to record the initial state of all forms.
/// 2. As the user modifies forms, call [trackFormChange] to compare
///    the current state against the initial snapshot.
/// 3. Before navigation or confirmation dialogs, check [isDirty] to
///    determine if there are unsaved changes.
///
/// ## Hash Calculation
///
/// The hash is calculated from meaningful form fields only. Empty or
/// incomplete forms are not tracked to avoid false positives. The hash
/// includes:
/// - Dependent name (party number)
/// - University name, class number, semester
/// - Amount fields (deserved, paid, invoice)
/// - Invoice number
/// - Attachments (existing and new)
///
/// See also:
/// - [SampleRequestUpdateFormStates] for the form state structure
class FormHashTrackerService {
  /// Creates a new [FormHashTrackerService] instance.
  FormHashTrackerService();

  final Map<String, int> _initialFormHashes = {};
  final Set<String> _dirtyFormIds = {};

  /// Returns `true` if any tracked form has been modified from its initial state.
  ///
  /// This is the primary check to determine if there are unsaved changes
  /// that should be confirmed before navigation or form submission.
  bool get isDirty => _dirtyFormIds.isNotEmpty;

  /// Returns an unmodifiable set of form IDs that have been modified.
  ///
  /// Useful for highlighting which specific forms have unsaved changes
  /// or for targeted validation messages.
  Set<String> get dirtyFormIds => Set.unmodifiable(_dirtyFormIds);

  /// Checks if a specific form has been modified from its initial state.
  ///
  /// [formId] The unique identifier of the form to check.
  ///
  /// Returns `true` if the form has been modified, `false` otherwise.
  bool isFormDirty(String formId) => _dirtyFormIds.contains(formId);

  // ---------------- Meaningful Check ----------------

  /// Determines if a form contains any meaningful data worth tracking.
  ///
  /// A form is considered "meaningful" if it has any non-empty values
  /// in its key fields. This prevents tracking empty forms that would
  /// trigger false dirty state warnings.
  ///
  /// [f] The form state to evaluate.
  ///
  /// Returns `true` if the form contains data, `false` if it's empty.
  bool _isFormMeaningful(SampleRequestUpdateFormStates f) {
    return f.dependentsName != null ||
        (f.universityName?.isNotEmpty ?? false) ||
        (f.classNumber?.isNotEmpty ?? false) ||
        f.semester != null ||
        (f.deservedAmount?.isNotEmpty ?? false) ||
        (f.paidAmountReserved?.isNotEmpty ?? false) ||
        (f.invoiceAmount?.isNotEmpty ?? false) ||
        (f.invoiceNumber?.isNotEmpty ?? false) ||
        (f.attachments?.isNotEmpty ?? false) ||
        (f.newAttachments?.isNotEmpty ?? false);
  }

  /// Computes a hash representing the current state of a form.
  ///
  /// The hash is computed using [Object.hashAll] on a list of key form
  /// fields. Attachment lists are sorted before hashing to ensure
  /// consistent hash values regardless of insertion order.
  ///
  /// [f] The form state to hash.
  ///
  /// Returns an integer hash value representing the form's content.
  int _formHash(SampleRequestUpdateFormStates f) {
    // Sort attachment lists for consistent hash ordering
    final attachmentIds = f.attachments?.map((a) => a.documentId).toList()
      ?..sort();
    final newAttachmentPaths = f.newAttachments
        ?.map((a) => a.attachmentFile?.path)
        .whereType<String>()
        .toList()
      ?..sort();

    return Object.hashAll([
      f.dependentsName?.partyNumber,
      f.universityName,
      f.classNumber,
      f.semester?.id,
      f.deservedAmount,
      f.paidAmountReserved,
      f.invoiceAmount,
      f.invoiceNumber,
      if (attachmentIds != null) Object.hashAll(attachmentIds) else null,
      if (newAttachmentPaths != null) Object.hashAll(newAttachmentPaths) else null,
    ]);
  }

  // ---------------- Snapshot ----------------

  /// Captures the initial state of all forms for later comparison.
  ///
  /// This method should be called once when forms are first loaded
  /// from the API or when form data is initialized. It clears any
  /// existing tracking data and records the hash of each meaningful form.
  ///
  /// [forms] A map of form IDs to their current states.
  void captureInitialSnapshot(
    Map<String, SampleRequestUpdateFormStates> forms,
  ) {
    _initialFormHashes.clear();
    _dirtyFormIds.clear();

    for (final entry in forms.entries) {
      if (_isFormMeaningful(entry.value)) {
        _initialFormHashes[entry.key] = _formHash(entry.value);
      }
    }
  }

  // ---------------- Update Tracking ----------------

  /// Tracks a change to a specific form and updates its dirty status.
  ///
  /// This method should be called whenever a form's state changes.
  /// It compares the current form hash against the initial snapshot
  /// and updates the dirty tracking accordingly:
  ///
  /// - If the current hash matches the initial hash, the form is clean
  /// - If the hashes differ, the form is marked as dirty
  /// - If neither exists (new empty form), the form is clean
  ///
  /// [formId] The unique identifier of the form that changed.
  /// [form] The current state of the form after the change.
  void trackFormChange(
    String formId,
    SampleRequestUpdateFormStates form,
  ) {
    final isMeaningful = _isFormMeaningful(form);
    final newHash = isMeaningful ? _formHash(form) : null;
    final initialHash = _initialFormHashes[formId];

    if (newHash == null && initialHash == null) {
      _dirtyFormIds.remove(formId);
    } else if (newHash != initialHash) {
      _dirtyFormIds.add(formId);
    } else {
      _dirtyFormIds.remove(formId);
    }
  }

  /// Removes a form from tracking entirely.
  ///
  /// Call this when a form is deleted from the state to prevent
  /// stale tracking data from affecting the [isDirty] check.
  ///
  /// [formId] The unique identifier of the form to remove.
  void removeForm(String formId) {
    _initialFormHashes.remove(formId);
    _dirtyFormIds.remove(formId);
  }

  /// Resets the tracker to its initial empty state.
  ///
  /// Call this when navigating away from the form screen or when
  /// reinitializing the form state from scratch.
  void reset() {
    _initialFormHashes.clear();
    _dirtyFormIds.clear();
  }
}
