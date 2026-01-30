import 'dart:convert';

import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';

class SampleRequestUpdateFormEntity {
  const SampleRequestUpdateFormEntity({
    required this.dependents,
  });

  final List<SampleRequestUpdateDependentEntity> dependents;

  Map<String, dynamic> toJson() {
    return {
      'dependents': dependents.map((e) => e.toJson()).toList(),
    };
  }

  /// Async json (converts File -> base64 json)
  Future<List<Map<String, dynamic>>> toJsonWithAttachments() async {
    return Future.wait(
      dependents.map((e) => e.toJsonWithAttachments()),
    );
  }
}

class SampleRequestUpdateDependentEntity {
  const SampleRequestUpdateDependentEntity({
    required this.requestID,
    required this.universityName,
    required this.invoiceAmount,
    required this.deservedAmount,
    required this.dependentsName,
    required this.partyNumber,
    required this.invoiceNum,
    required this.semesters,
    required this.classNumber,
    required this.academicYear,
    required this.attachments,
    required this.newAttachments,
  });

  final String requestID;
  final String universityName;
  final int invoiceAmount;
  final int deservedAmount;
  final String dependentsName;
  final String partyNumber;
  final String invoiceNum;
  final String semesters;
  final int classNumber;
  final String academicYear;
  final List<SampleDependenceAttachmentsEntity> attachments;
  final List<SampleDependenceAttachmentsEntity> newAttachments;

  /// Normal sync json (keeps attachments as is OR you can exclude)
  Map<String, dynamic> toJson() {
    return {
      'requestId': requestID,
      'universityName': universityName,
      'invoiceAmount': invoiceAmount,
      'deservedAmount': deservedAmount,
      'dependentsName': dependentsName,
      'partyNumber': partyNumber,
      'invoiceNum': invoiceNum,
      'semesters': semesters,
      'classNumber': classNumber,
      'academicYear': academicYear,
      'attachments': <Map<String, dynamic>>[],
    };
  }

  /// ✅ Converts files to required json:
  Future<Map<String, dynamic>> toJsonWithAttachments() async {
    return {
      'requestId': requestID,
      'universityName': universityName,
      'invoiceAmount': invoiceAmount,
      'deservedAmount': deservedAmount,
      'dependentsName': dependentsName,
      'partyNumber': partyNumber,
      'invoiceNum': invoiceNum,
      'semesters': semesters,
      'classNumber': classNumber,
      'academicYear': academicYear,
      'attachments': await Future.wait(
        newAttachments.map(_fileToAttachmentJson),
      ),
    };
  }

  Future<Map<String, dynamic>> _fileToAttachmentJson(
    SampleDependenceAttachmentsEntity file,
  ) async {
    final bytes = await file.attachmentFile?.readAsBytes();
    if (bytes != null) {
      final base64String = base64Encode(bytes);

      final fileName = file.attachmentFile!.path.split('/').last;
      final fileType = fileName.contains('.') ? fileName.split('.').last : '';

      return {
        'fileName': fileName,
        'fileType': fileType,
        'attachmentBase64': base64String,
      };
    } else {
      return {};
    }
  }
}
