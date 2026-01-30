import 'package:flutter/material.dart';
import 'package:sample_allowances/src/constants.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/widgets/sample_details_page_app_widgets.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';

const defaultStyle = CnButtonDefaultStyle();

class SampleDetailsBottomBarApp extends StatelessWidget {
  const SampleDetailsBottomBarApp({
    required this.requestId,
    super.key,
    this.isFromPending = false,
  });

  final bool isFromPending;
  final String requestId;

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = keyboardHeight > 0
        ? keyboardHeight
        : MediaQuery.of(context).viewPadding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: ColorPalette.white,
        boxShadow: [
          BoxShadow(
            color: ColorPalette.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding:
          const EdgeInsets.symmetric(
            vertical: 24,
            horizontal: 20,
          ).copyWith(
            bottom: bottomPadding + kExtraKeyboardPadding,
          ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isFromPending)
            SampleDetailsApproveRejectApp(
              requestId: requestId,
            )
          else
            CnCommonButton(
              style: defaultStyle.copyWith(
                backgroundColor: ColorPalette.cream100,
                textStyle: defaultStyle.textStyle.copyWith(
                  color: ColorPalette.black,
                ),
              ),
              model: ButtonModel(
                text: context.loc.sample_details_bottom_bar_app_back,
              ),
              onPressed: () {
                context.pop();
              },
            ),
        ],
      ),
    );
  }
}
