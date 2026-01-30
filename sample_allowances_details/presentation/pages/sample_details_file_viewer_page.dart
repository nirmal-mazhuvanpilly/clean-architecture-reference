import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/pages/sample_details_file_viewer_page_app.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleDetailsFileViewerPage extends StatelessWidget {
  const SampleDetailsFileViewerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
    return PlatformWrapper(
      mobileBuilder: (context) => SampleDetailsFileViewerPageApp(
        base64String: extra?['base64String'] as String? ?? '',
        fileName: extra?['fileName'] as String? ?? '',
      ),
      webBuilder: (context) => throw UnimplementedError('Not implemented'),
    );
  }
}
