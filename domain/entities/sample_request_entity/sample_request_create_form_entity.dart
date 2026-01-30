import 'dart:convert';
import 'dart:io';

class SampleRequestCreateFormEntity {
  const SampleRequestCreateFormEntity({
    required this.dependents,
  });

  final List<SampleRequestDependentEntity> dependents;

  Map<String, dynamic> toJson() {
    return {
      'dependents': dependents.map((e) => e.toJson()).toList(),
    };
  }

  /// Async json (converts File -> base64 json)
  Future<Map<String, dynamic>> toJsonWithAttachments() async {
    return {
      'dependents': await Future.wait(
        dependents.map((e) => e.toJsonWithAttachments()),
      ),
    };
  }
}

class SampleRequestDependentEntity {
  const SampleRequestDependentEntity({
    required this.requestID,
    required this.universityName,
    required this.amount,
    required this.choosed,
    required this.dependentsName,
    required this.partyNumber,
    required this.invoiceNum,
    required this.semesters,
    required this.classNumber,
    required this.academicYear,
    required this.attachments,
  });

  final String requestID;
  final String universityName;
  final int amount;
  final String choosed;
  final String dependentsName;
  final String partyNumber;
  final String invoiceNum;
  final String semesters;
  final int classNumber;
  final String academicYear;
  final List<File> attachments;

  /// Normal sync json (keeps attachments as is OR you can exclude)
  Map<String, dynamic> toJson() {
    return {
      'requestID': requestID,
      'universityName': universityName,
      'amount': amount,
      'choosed': choosed,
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
      'requestID': requestID,
      'universityName': universityName,
      'amount': amount,
      'choosed': choosed,
      'dependentsName': dependentsName,
      'partyNumber': partyNumber,
      'invoiceNum': invoiceNum,
      'semesters': semesters,
      'classNumber': classNumber,
      'academicYear': academicYear,
      'attachments': await Future.wait(
        attachments.map(_fileToAttachmentJson),
      ),
    };
  }

  Future<Map<String, dynamic>> _fileToAttachmentJson(File file) async {
    final bytes = await file.readAsBytes();
    final base64String = base64Encode(bytes);

    final fileName = file.path.split('/').last;
    final fileType = fileName.contains('.') ? fileName.split('.').last : '';

    return {
      'fileName': fileName,
      'fileType': fileType,
      'attachmentBase64': base64String,
    };
  }
}
