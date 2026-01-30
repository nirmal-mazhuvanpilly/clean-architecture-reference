import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/pages/sample_update_request_page_app.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleUpdateRequestPage extends StatelessWidget {
  const SampleUpdateRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
    return PlatformWrapper(
      mobileBuilder: (context) => SampleUpdateRequestPageApp(
        requestId: extra?['requestId'] as String? ?? '',
      ),
      webBuilder: (context) => throw UnimplementedError('Not implemented'),
    );
  }
}
