import 'package:flutter/material.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';

class SampleListingSearchApp extends StatelessWidget {
  const SampleListingSearchApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ).copyWith(bottom: 24),
      child: const CnSampleAllowancesSearchBar(),
    );
  }
}
