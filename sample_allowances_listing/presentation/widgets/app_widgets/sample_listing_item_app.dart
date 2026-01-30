import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/entities/sample_allowance_listing/sample_allowances_entity.dart';
import 'package:sample_allowances/src/internals/enums/internal_enums.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/extensions/extensions.dart';

class SampleAllowanceListingItemModel {
  const SampleAllowanceListingItemModel({
    this.requestId,
    this.invoiceNo,
    this.dependentsName,
    this.academicYear,
    this.universityName,
    this.deservedAmount,
    this.classNo,
    this.status,
    this.onView,
  });

  final String? requestId;
  final String? invoiceNo;
  final String? dependentsName;
  final String? academicYear;
  final String? universityName;
  final String? deservedAmount;
  final String? classNo;
  final StatusType? status;
  final VoidCallback? onView;

  SampleAllowanceListingItemModel copyWith({
    String? requestId,
    String? invoiceNo,
    String? dependentsName,
    String? academicYear,
    String? universityName,
    String? deservedAmount,
    String? classNo,
    StatusType? status,
    VoidCallback? onView,
  }) {
    return SampleAllowanceListingItemModel(
      requestId: requestId ?? this.requestId,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      dependentsName: dependentsName ?? this.dependentsName,
      academicYear: academicYear ?? this.academicYear,
      universityName: universityName ?? this.universityName,
      deservedAmount: deservedAmount ?? this.deservedAmount,
      classNo: classNo ?? this.classNo,
      status: status ?? this.status,
      onView: onView ?? this.onView,
    );
  }
}

final buttonStyle = CnButtonDefaultStyle(
  height: 42,
  textStyle: AppTypography.typo.medium14.copyWith(
    color: ColorPalette.primaryColor,
  ),

  borderColor: ColorPalette.primaryColor,
  borderWidth: 1,
  borderRadius: 12,
  backgroundColor: ColorPalette.white,
  splashColor: ColorPalette.primaryColor5,
  highlightColor: ColorPalette.primaryColor10,
);

class SampleListingItemApp extends StatelessWidget {
  const SampleListingItemApp(this.item, {super.key});

  final SampleAllowancesEntity? item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (item?.workflowState == 'Not Submitted') {
          unawaited(
            context.goPushNamed(
              RouteNames.sampleAllowancesUpdateRequest,
              extra: {
                'requestId': item?.requestId ?? '',
              },
            ),
          );
        } else {
          unawaited(
            context.goPushNamed(
              extra: {
                'requestId': item?.requestId ?? '',
              },
              RouteNames.sampleAllowancesDetails,
            ),
          );
        }
      },
      child: CnCustomDottedBorder(
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.zero,
                child: CnInfoItemTile(
                  label: context
                      .loc
                      .sample_listing_item_app_sample_allowance,
                  labelStyle: context.zTypo.medium16.copyWith(),
                  value:
                      '${item?.requestId ?? ''} - ${item?.date?.toDateTime()?.toDdMmYyyy() ?? ''}',
                  valueStyle: context.zTypo.book14.copyWith(
                    color: ColorPalette.black80,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: EdgeInsetsDirectional.zero,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: 107,
                ),
                child: CnCurrentStatusCard(
                  status: (item?.workflowState ?? '').toStatusType(),
                ),
              ),
            ),
          ],
        ),
        // child: Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     LayoutBuilder(
        //       builder: (context, constraints) {
        //         final halfWidth = (constraints.maxWidth / 2) - 5;
        //         return Wrap(
        //           runSpacing: 10,
        //           spacing: 10,
        //           children: [
        //             CnInfoItemTile(
        //               width: halfWidth,
        //               label: 'Request ID',
        //               value: item?.requestId ?? '-',
        //             ),
        //             CnInfoItemTile(
        //               width: halfWidth,
        //               label: 'Academic Year',
        //               value: item?.academicYear ?? '-',
        //             ),
        //           ],
        //         );
        //       },
        //     ),
        //   ],
        // ),
      ),
    );
  }
}
