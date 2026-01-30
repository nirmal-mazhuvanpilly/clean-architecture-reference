import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/pages/sample_details_page_app.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleDetailsPage extends StatelessWidget {
  const SampleDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
    return PlatformWrapper(
      mobileBuilder: (context) => SampleDetailsPageApp(
        requestId: extra?['requestId'] as String? ?? '',
        isFromApproval: extra?['isFromPendingApproval'] as bool? ?? false,
      ),
      webBuilder: (context) => throw UnimplementedError('Not implemented'),
    );
  }
}
