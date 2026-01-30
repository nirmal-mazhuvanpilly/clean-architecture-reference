import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/widgets/sample_details_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class RequestDetailsItemModel {
  const RequestDetailsItemModel({
    this.dependentsName,
    this.academicYear,
    this.universityName,
    this.classNo,
    this.semesters,
    this.invoiceNo,
    this.invoiceAmount,
    this.deserveAmount,
    this.paidAmountReserved,
    this.attachments,
  });

  final String? dependentsName;
  final String? academicYear;
  final String? universityName;
  final String? classNo;
  final String? semesters;
  final String? invoiceNo;
  final String? invoiceAmount;
  final String? deserveAmount;
  final String? paidAmountReserved;
  final List<SampleDependenceAttachmentsEntity?>? attachments;

  RequestDetailsItemModel copyWith({
    String? dependentsName,
    String? academicYear,
    String? universityName,
    String? classNo,
    String? semesters,
    String? invoiceNo,
    String? invoiceAmount,
    String? deserveAmount,
    String? paidAmountReserved,
    List<SampleDependenceAttachmentsEntity>? attachments,
  }) {
    return RequestDetailsItemModel(
      dependentsName: dependentsName ?? this.dependentsName,
      academicYear: academicYear ?? this.academicYear,
      universityName: universityName ?? this.universityName,
      classNo: classNo ?? this.classNo,
      semesters: semesters ?? this.semesters,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      invoiceAmount: invoiceAmount ?? this.invoiceAmount,
      deserveAmount: deserveAmount ?? this.deserveAmount,
      paidAmountReserved: paidAmountReserved ?? this.paidAmountReserved,
      attachments: attachments,
    );
  }
}

class SampleDetailsInfoApp extends StatelessWidget {
  const SampleDetailsInfoApp({super.key, this.item});

  final RequestDetailsItemModel? item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final halfWidth = (constraints.maxWidth / 2) - 5;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5, bottom: 20),
                  child: CnDottedLine(),
                ),
                Wrap(
                  runSpacing: 10,
                  spacing: 10,
                  children: [
                    CnInfoItemTile(
                      width: halfWidth,
                      label: context
                          .loc
                          .sample_details_info_app_dependents_name,
                      value: item?.dependentsName ?? '',
                    ),
                    CnInfoItemTile(
                      width: halfWidth,
                      label:
                          context.loc.sample_details_info_app_academic_year,
                      value: item?.academicYear ?? '',
                    ),
                  ],
                ),
              ],
            );
          },
        ),
        const SizedBox(
          height: 10,
        ),
        CnInfoItemTile(
          label: context.loc.sample_details_info_app_university_name,
          value: item?.universityName ?? '',
        ),
        const SizedBox(
          height: 10,
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final halfWidth = (constraints.maxWidth / 2) - 5;
            return Wrap(
              runSpacing: 10,
              spacing: 10,
              children: [
                CnInfoItemTile(
                  width: halfWidth,
                  label: context.loc.sample_details_info_app_class_no,
                  value: item?.classNo ?? '',
                ),
                CnInfoItemTile(
                  width: halfWidth,
                  label: context.loc.sample_details_info_app_semesters,
                  value: (item?.semesters ?? '').formatSemester(),
                ),
                CnInfoItemTile(
                  width: halfWidth,
                  label:
                      context.loc.sample_details_info_app_invoice_receipt_no,
                  value: item?.invoiceNo ?? '',
                ),
                CnInfoItemTile(
                  width: halfWidth,
                  label: context.loc.sample_details_info_app_invoice_amount,
                  value: item?.invoiceAmount ?? '',
                ),
                CnInfoItemTile(
                  width: halfWidth,
                  label:
                      context.loc.sample_details_info_app_paid_amt_deserved,
                  value: item?.paidAmountReserved ?? '',
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        if (item?.attachments != null &&
            (item?.attachments?.isNotEmpty ?? false))
          SampleDetailsAttachmentsApp(
            attachments: item?.attachments,
          ),
      ],
    );
  }
}

extension SemesterExtension on String? {
  String formatSemester() {
    final value = this?.trim().toLowerCase() ?? '';
    switch (value) {
      case 'semester1':
        return 'Semester 1';
      case 'semester2':
        return 'Semester 2';
      case 'semester3':
        return 'Semester 3';
      case 'semester4':
        return 'All';
      default:
        return '';
    }
  }
}
