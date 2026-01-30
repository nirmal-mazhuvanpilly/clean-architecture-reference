import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/widgets/sample_listing_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_bars/cn_common_app_bar.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';

class SampleListingPageApp extends StatelessWidget {
  const SampleListingPageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: ColorPalette.white,
      extendBodyBehindAppBar: true,
      appBar: CnCommonAppBar(
        title: 'Sample Allowances',
        backgroundColor: ColorPalette.primaryColor,
      ),
      body: ColoredBox(
        color: ColorPalette.primaryColor,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              SampleListingSearchApp(),
              SampleListingApp(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SampleListingBottomBarApp(),
    );
  }
}
