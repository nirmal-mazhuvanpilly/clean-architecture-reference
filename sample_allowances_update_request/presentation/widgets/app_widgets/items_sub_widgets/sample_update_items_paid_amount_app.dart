import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleUpdateItemsPaidAmountApp extends StatelessWidget {
  const SampleUpdateItemsPaidAmountApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context) {
    return CnInfoCustomItemWithSuffixTile(
      label: context.loc.sample_request_item_app_paid_amount_deserved,
      child: Consumer(
        builder: (context, ref, child) {
          final paidAmountReserved = ref.watch(
            sampleRequestUpdateViewModelProvider.select((s) {
              final form = s.formsById[formId];
              return form?.paidAmountReserved;
            }),
          );
          return Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: ColorPalette.cream50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorPalette.black08),
            ),
            child: Text(
              'QAR ${paidAmountReserved ?? ''}',
              style: context.zTypo.roman14.copyWith(
                height: 24 / 14,
                color: ColorPalette.black40,
              ),
            ),
          );
        },
      ),
    );
  }
}
