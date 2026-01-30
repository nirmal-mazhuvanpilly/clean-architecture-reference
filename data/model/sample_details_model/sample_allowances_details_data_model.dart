import 'package:sample_allowances/src/utils/helpers/json_converters.dart';

class SampleAllowancesDetailsRecordData {
  SampleAllowancesDetailsRecordData({
    this.data,
    this.isSucceeded,
    this.message,
    this.statusCode,
  });

  factory SampleAllowancesDetailsRecordData.fromJson(
    Map<String, dynamic> json,
  ) => SampleAllowancesDetailsRecordData(
    data: SampleAllowancesDetailsData.fromJsonSafe(json['data']),
    isSucceeded: JsonConverters.toBool(json['isSucceeded']),
    message: JsonConverters.toStringSafe(json['message']),
    statusCode: JsonConverters.toInt(json['statusCode']),
  );

  final SampleAllowancesDetailsData? data;
  final bool? isSucceeded;
  final String? message;
  final int? statusCode;
}

class SampleAllowancesDetailsData {
  SampleAllowancesDetailsData({
    this.sampleAllowance,
    this.sampleAllowanceDependents,
  });

  factory SampleAllowancesDetailsData.fromJson(Map<String, dynamic> json) {
    return SampleAllowancesDetailsData(
      sampleAllowance: SampleAllowance.fromJsonSafe(
        json['sampleAllowance'],
      ),
      sampleAllowanceDependents:
          (json['sampleAllowanceDependents'] is List)
          ? (json['sampleAllowanceDependents'] as List)
                .map(SampleAllowanceDependents.fromJsonSafe)
                .whereType<SampleAllowanceDependents>()
                .toList()
          : null,
    );
  }

  static SampleAllowancesDetailsData? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return SampleAllowancesDetailsData.fromJson(json);
    }
    return null;
  }

  final SampleAllowance? sampleAllowance;
  final List<SampleAllowanceDependents>? sampleAllowanceDependents;
}

class SampleAllowance {
  SampleAllowance({
    this.dataAreaId,
    this.requestId,
    this.personnelNumber,
    this.academicYear,
    this.grade,
    this.workflowState,
    this.date,
    this.hcmWorker,
    this.payJournalIdRef,
    this.payment,
    this.attachments,
    this.pendingWKAppovalUsers,
  });

  factory SampleAllowance.fromJson(Map<String, dynamic> json) {
    return SampleAllowance(
      dataAreaId: JsonConverters.toStringSafe(json['dataAreaId']),
      requestId: JsonConverters.toStringSafe(json['RequestID']),
      personnelNumber: JsonConverters.toStringSafe(json['PersonnelNumber']),
      academicYear: JsonConverters.toStringSafe(json['AcademicYear']),
      grade: JsonConverters.toStringSafe(json['Grade']),
      workflowState: JsonConverters.toStringSafe(json['WorkflowState']),
      date: JsonConverters.toStringSafe(json['Date']),
      hcmWorker: JsonConverters.toInt(json['HcmWorker']),
      payJournalIdRef: JsonConverters.toStringSafe(json['PayJournalIDRef']),
      payment: JsonConverters.toStringSafe(json['Payment']),
      pendingWKAppovalUsers: JsonConverters.toStringSafe(
        json['pendingWKAppovalUsers'],
      ),
    );
  }

  static SampleAllowance? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return SampleAllowance.fromJson(json);
    }
    return null;
  }

  final String? dataAreaId;
  final String? requestId;
  final String? personnelNumber;
  final String? academicYear;
  final String? grade;
  final String? workflowState;
  final String? date;
  final int? hcmWorker;
  final String? payJournalIdRef;
  final String? payment;
  final List<SampleDependentsAttachments>? attachments;
  final String? pendingWKAppovalUsers;
}

class SampleAllowanceDependents {
  SampleAllowanceDependents({
    this.name,
    this.academicYear,
    this.universityName,
    this.classNo,
    this.semesters,
    this.invoiceNo,
    this.invoiceAmount,
    this.deservedAmount,
    this.paidAmountReserved,
    this.attachments,
    this.partyNumber,
  });

  factory SampleAllowanceDependents.fromJson(Map<String, dynamic> json) {
    return SampleAllowanceDependents(
      name: JsonConverters.toStringSafe(json['dependentsName']),
      academicYear: JsonConverters.toStringSafe(json['academicYear']),
      universityName: JsonConverters.toStringSafe(json['universityName']),
      classNo: JsonConverters.toStringSafe(json['classNumber']),
      semesters: JsonConverters.toStringSafe(json['NA_Semesters']),
      invoiceNo: JsonConverters.toStringSafe(json['inviceRecivedNo']),
      invoiceAmount: JsonConverters.toStringSafe(json['amount']),
      deservedAmount: JsonConverters.toStringSafe(json['paidDeservedAmount']),
      paidAmountReserved: JsonConverters.toStringSafe(
        json['paidDeservedAmount'],
      ),
      attachments: (json['attachments'] as List)
          .map(SampleDependentsAttachments.fromJsonSafe)
          .whereType<SampleDependentsAttachments>()
          .toList(),
      partyNumber: JsonConverters.toStringSafe(json['partyNumber']),
    );
  }

  static SampleAllowanceDependents? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return SampleAllowanceDependents.fromJson(json);
    }
    return null;
  }

  final String? name;
  final String? academicYear;
  final String? universityName;
  final String? classNo;
  final String? semesters;
  final String? invoiceNo;
  final String? invoiceAmount;
  final String? deservedAmount;
  final String? paidAmountReserved;
  final List<SampleDependentsAttachments?>? attachments;
  final String? partyNumber;
}

class SampleDependentsAttachments {
  const SampleDependentsAttachments({
    this.documentId,
    this.fileName,
    this.fileType,
    this.attachmentLink,
  });

  factory SampleDependentsAttachments.fromJson(Map<String, dynamic> json) {
    return SampleDependentsAttachments(
      documentId: JsonConverters.toStringSafe(json['documentId']),
      fileName: JsonConverters.toStringSafe(json['fileName']),
      fileType: JsonConverters.toStringSafe(json['fileType']),
      attachmentLink: JsonConverters.toStringSafe(json['attachmentLink']),
    );
  }

  static SampleDependentsAttachments? fromJsonSafe(dynamic json) {
    if (json is Map<String, dynamic>) {
      return SampleDependentsAttachments.fromJson(json);
    }
    return null;
  }

  final String? documentId;
  final String? fileName;
  final String? fileType;
  final String? attachmentLink;
}
