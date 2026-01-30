import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleDetailsCurrentStatusApp extends StatelessWidget {
  const SampleDetailsCurrentStatusApp(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  context
                      .loc
                      .sample_details_current_status_app_current_status,
                  style: context.zTypo.roman16.copyWith(
                    color: context.zColors.black,
                  ),
                ),
              ),
              Flexible(
                child: CnCurrentStatusCard(
                  status: (details.allowance?.workflowState ?? '')
                      .toStatusType(),
                  isFromDetails: true,
                ),
              ),
            ],
          ),
          if (details.allowance?.workflowState == 'PendingApproval')
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: context.loc.permission_request_pending_with,
                      style: context.zTypo.roman14,
                    ),
                    TextSpan(
                      text:
                          details.allowance?.pendingWKAppovalUsers
                              .extractUsernamesFromDartString() ??
                          '-',
                      style: context.zTypo.roman14.copyWith(
                        color: ColorPalette.black80,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.start,
              ),
            ),
        ],
      ),
    );
  }
}
