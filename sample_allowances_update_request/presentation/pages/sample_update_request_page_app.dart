import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/sample_request_update_api_status_states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/core_widgets/core_widgets.dart';

class SampleUpdateRequestPageApp extends StatelessWidget {
  const SampleUpdateRequestPageApp({required this.requestId, super.key});

  final String requestId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.white,
      appBar: const CnCommonAppBar(
        title: 'Sample Allowance Update Request',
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
          child: Consumer(
            builder: (context, ref, child) {
              final getSampleDetailsDataState = ref.watch(
                sampleRequestUpdateViewModelProvider.select(
                  (value) => value.getSampleDetailsData,
                ),
              );

              return getSampleDetailsDataState.when(
                initial: () {
                  return const Center(child: CircularProgressIndicator());
                },
                loading: () {
                  return const Center(child: CircularProgressIndicator());
                },
                success: (data) {
                  return const SampleUpdateRequestFormViewApp();
                },
                error: (String message) => EmptyHandler(
                  onRetry: () {
                    unawaited(
                      ref
                          .read(
                            sampleRequestUpdateViewModelProvider.notifier,
                          )
                          .getSampleDetailsData(requestId),
                    );
                  },
                ),
                noInternet: () => NoInternetHandler(
                  onRetry: () {
                    unawaited(
                      ref
                          .read(
                            sampleRequestUpdateViewModelProvider.notifier,
                          )
                          .getSampleDetailsData(requestId),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: SampleUpdateRequestBottomBarApp(
        requestId: requestId,
      ),
    );
  }
}
