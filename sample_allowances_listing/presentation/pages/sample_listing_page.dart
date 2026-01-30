import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/pages/sample_listing_page_app.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleListingPage extends StatelessWidget {
  const SampleListingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformWrapper(
      mobileBuilder: (context) => const SampleListingPageApp(),
      webBuilder: (context) => throw UnimplementedError('Not implemented'),
    );
  }
}
