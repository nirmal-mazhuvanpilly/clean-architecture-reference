/// Service for handling attachment file operations in sample allowances.
///
/// This file contains the [AttachmentFileService] class, which provides
/// utilities for converting base64-encoded attachment data into actual
/// file objects that can be used in the UI and form submissions.
///
/// {@category Sample Allowances}
/// {@category ViewModels}
library;

import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

/// A service that handles the conversion and management of attachment files
/// for sample allowance requests.
///
/// This service is responsible for:
/// - Converting base64-encoded attachment data to [File] objects
/// - Sanitizing file names for safe file system storage
/// - Determining file extensions from MIME types
/// - Managing temporary file storage
///
/// ## File Storage
///
/// All converted files are stored in the system's temporary directory,
/// obtained via [getTemporaryDirectory]. These files should be considered
/// ephemeral and may be cleaned up by the operating system.
///
/// See also:
/// - [SampleDependenceAttachmentsEntity] for the attachment entity structure
class AttachmentFileService {
  /// Creates a new [AttachmentFileService] instance.
  const AttachmentFileService();

  /// Converts base64-encoded attachments to entities with [File] objects populated.
  ///
  /// This method processes a list of attachment entities that may contain
  /// base64-encoded file data in their [attachmentLink] property. For each
  /// valid attachment, it:
  /// 1. Decodes the base64 data
  /// 2. Determines the appropriate file extension
  /// 3. Creates a temporary file with the decoded content
  /// 4. Returns a new entity with the [attachmentFile] property populated
  ///
  /// ## Parameters
  ///
  /// - [attachments]: A list of attachment entities to process. Null items
  ///   and items without valid base64 data are handled gracefully.
  ///
  /// ## Returns
  ///
  /// A list of [SampleDependenceAttachmentsEntity] objects with their
  /// [attachmentFile] property populated with actual [File] objects.
  Future<List<SampleDependenceAttachmentsEntity>> attachmentsEntityWithFiles(
    List<SampleDependenceAttachmentsEntity?>? attachments,
  ) async {
    if (attachments == null || attachments.isEmpty) return [];

    final tempDir = await getTemporaryDirectory();
    final result = <SampleDependenceAttachmentsEntity>[];

    for (final item in attachments) {
      if (item == null) continue;

      final base64Str = item.attachmentLink;
      if (base64Str == null || base64Str.trim().isEmpty) {
        result.add(item);
        continue;
      }

      final cleanBase64 = base64Str.split(',').last;
      final bytes = base64Decode(cleanBase64);

      final ext = _extensionFromFileType(item.fileType);
      final sanitizedName = _sanitizeFileName(item.fileName);
      final finalName = _buildFileName(sanitizedName, ext);

      final filePath = '${tempDir.path}/$finalName';
      final file = await File(filePath).writeAsBytes(bytes, flush: true);

      result.add(
        SampleDependenceAttachmentsEntity(
          documentId: item.documentId,
          fileName: item.fileName,
          fileType: item.fileType,
          attachmentLink: item.attachmentLink,
          attachmentFile: file,
        ),
      );
    }

    return result;
  }

  /// Sanitizes a file name by removing or replacing invalid characters.
  ///
  /// This method performs the following transformations:
  /// - Removes characters that are invalid in file system paths: `\ / : * ? " < > |`
  /// - Collapses multiple whitespace characters into single spaces
  /// - Removes trailing spaces and dots
  /// - Truncates the name to 80 characters maximum
  ///
  /// [input] The raw file name to sanitize.
  ///
  /// Returns a sanitized file name safe for use in file system operations,
  /// or an empty string if the input is null or empty.
  String _sanitizeFileName(String? input) {
    var name = (input ?? '').trim();
    if (name.isEmpty) return '';

    name = name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    name = name.replaceAll(RegExp(r'\s+'), ' ');
    name = name.replaceAll(RegExp(r'[ .]+$'), '');

    if (name.length > 80) {
      name = name.substring(0, 80);
    }

    return name;
  }

  /// Builds a final file name by combining a sanitized name with an extension.
  ///
  /// If [name] is null or empty, generates a unique name using the current
  /// timestamp in the format `attachment_<milliseconds><ext>`.
  ///
  /// If the name already contains a dot (indicating an existing extension)
  /// or if [ext] is empty, returns the safe name as-is.
  ///
  /// [name] The sanitized file name (or null/empty for auto-generation).
  /// [ext] The file extension to append (including the leading dot).
  ///
  /// Returns a complete file name with extension.
  String _buildFileName(String? name, String ext) {
    final safeName = (name != null && name.isNotEmpty)
        ? name
        : 'attachment_${DateTime.now().millisecondsSinceEpoch}$ext';

    if (safeName.contains('.') || ext.isEmpty) return safeName;
    return '$safeName$ext';
  }

  /// Determines the file extension from a MIME type or file type string.
  ///
  /// This method checks for common file types used in attachments:
  /// - PDF files → `.pdf`
  /// - PNG images → `.png`
  /// - JPEG images → `.jpg`
  ///
  /// The matching is case-insensitive and uses substring matching,
  /// so both `application/pdf` and `pdf` will correctly return `.pdf`.
  ///
  /// [fileType] The MIME type or file type string to parse.
  ///
  /// Returns the corresponding file extension (including leading dot),
  /// or an empty string if the type is not recognized.
  String _extensionFromFileType(String? fileType) {
    final type = (fileType ?? '').toLowerCase();

    if (type.contains('pdf')) return '.pdf';
    if (type.contains('png')) return '.png';
    if (type.contains('jpg') || type.contains('jpeg')) return '.jpg';

    return '';
  }
}
