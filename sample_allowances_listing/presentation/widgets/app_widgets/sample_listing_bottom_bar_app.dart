import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleListingBottomBarApp extends StatelessWidget {
  const SampleListingBottomBarApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CnKeyboardSlideFadeSwitcher(
      child: CnCommonButton(
        model: ButtonModel(
          text: context
              .loc
              .sample_listing_bottom_bar_app_apply_for_sample_allowances,
        ),
        onPressed: () {
          unawaited(
            context.goPushNamed(RouteNames.sampleAllowancesRequest),
          );
        },
      ),
    );
  }
}
