import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/pages/sample_request_page_app.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleRequestPage extends StatelessWidget {
  const SampleRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformWrapper(
      mobileBuilder: (context) => const SampleRequestPageApp(),
      webBuilder: (context) => throw UnimplementedError('Not implemented'),
    );
  }
}
