import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/widgets/sample_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';

class SampleRequestPageApp extends StatelessWidget {
  const SampleRequestPageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.white,
      appBar: const CnCommonAppBar(
        title: 'Sample Allowance Request',
        backgroundColor: ColorPalette.primaryColor,
      ),
      body: ColoredBox(
        color: ColorPalette.primaryColor,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: ColorPalette.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: const SampleRequestFormViewApp(),
        ),
      ),
      bottomNavigationBar: const SampleRequestBottomBarApp(),
    );
  }
}
