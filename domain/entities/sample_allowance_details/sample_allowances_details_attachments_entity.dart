import 'dart:io';

import 'package:equatable/equatable.dart';

class SampleDependenceAttachmentsEntity extends Equatable {
  const SampleDependenceAttachmentsEntity({
    this.documentId,
    this.fileName,
    this.fileType,
    this.attachmentLink,
    this.attachmentFile,
  });

  final String? documentId;
  final String? fileName;
  final String? fileType;
  final String? attachmentLink;
  final File? attachmentFile;

  @override
  List<Object?> get props => [
    documentId,
    fileName,
    fileType,
    attachmentLink,
    attachmentFile,
  ];
}
