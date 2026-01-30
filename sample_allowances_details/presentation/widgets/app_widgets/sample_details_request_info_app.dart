import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/entities/sample_allowance_details/sample_allowances_details_container_entity.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/extensions/extensions.dart';

class SampleDetailsRequestInfoApp extends StatelessWidget {
  const SampleDetailsRequestInfoApp(
    this.details, {
    super.key,
  });

  final SampleAllowancesDetailsContainerEntity details;

  @override
  Widget build(BuildContext context) {
    return CnCustomDottedBorder(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.loc.sample_details_request_info_app_request_information,
            style: context.zTypo.roman18.copyWith(
              color: context.zColors.black,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CnInfoItemTile(
                  label:
                      context.loc.sample_details_request_info_app_request_id,
                  value: details.allowance?.requestId ?? '',
                ),
              ),
              Expanded(
                child: CnInfoItemTile(
                  label: context
                      .loc
                      .sample_details_request_info_app_request_date,
                  value: details.allowance?.transactionDate?.toDDMMYYYY() ?? '',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          CnInfoItemTile(
            label: context.loc.sample_details_paid,
            value: details.allowance?.paymentStatus ?? '',
          ),
        ],
      ),
    );
  }
}
