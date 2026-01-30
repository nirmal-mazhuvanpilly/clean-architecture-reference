import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/state/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/view_model/sample_allowances_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/widgets/sample_listing_page_app_widgets.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleListingApp extends StatelessWidget {
  const SampleListingApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
          color: ColorPalette.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 24,
            ),
            Text(
              context.loc.sample_listing_app_sample_allowance_requests,
              style: context.zTypo.heavy18.copyWith(
                color: context.zColors.black,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Expanded(
              child: Consumer(
                builder: (context, ref, child) {
                  final sampleAllowancesDataState = ref.watch(
                    sampleAllowancesViewModelProvider.select(
                      (s) => s.sampleAllowancesData,
                    ),
                  );
                  final hasMore = ref.watch(
                    sampleAllowancesViewModelProvider.select(
                      (state) => state.hasMore,
                    ),
                  );

                  final isPaginating = ref.watch(
                    sampleAllowancesViewModelProvider.select(
                      (state) => state.isPaginating,
                    ),
                  );
                  return sampleAllowancesDataState.when(
                    initial: () => const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: CnCommonListingShimmerList(),
                    ),
                    loading: () => const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: CnCommonListingShimmerList(),
                    ),
                    success: (data) => (data?.data?.isEmpty ?? true)
                        ? EmptyHandler(
                            onRetry: () {
                              unawaited(
                                ref
                                    .read(
                                      sampleAllowancesViewModelProvider
                                          .notifier,
                                    )
                                    .loadInitial(),
                              );
                            },
                          )
                        : NotificationListener<ScrollNotification>(
                            onNotification: (scrollInfo) {
                              if (scrollInfo.metrics.pixels ==
                                      scrollInfo.metrics.maxScrollExtent &&
                                  hasMore &&
                                  !isPaginating) {
                                WidgetsBinding.instance.addPostFrameCallback(
                                  (timeStamp) async {
                                    await ref
                                        .read(
                                          sampleAllowancesViewModelProvider
                                              .notifier,
                                        )
                                        .loadMore();
                                  },
                                );
                              }
                              return false;
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: RefreshIndicator(
                                onRefresh: () async {
                                  ref.invalidate(
                                    sampleAllowancesViewModelProvider,
                                  );
                                },
                                child: ListView.separated(
                                  itemCount:
                                      (data?.data?.length ?? 0) +
                                      (isPaginating ? 1 : 0),
                                  itemBuilder: (context, index) {
                                    final list = data?.data ?? [];
                                    // Show Bottom loader as the last item
                                    if (isPaginating && index == list.length) {
                                      return const CnCommonListingShimmerItem();
                                    }
                                    return SampleListingItemApp(
                                      list[index],
                                    );
                                  },
                                  separatorBuilder: (context, index) {
                                    return const SizedBox(height: 10);
                                  },
                                ),
                              ),
                            ),
                          ),
                    error: (String message) => ErrorHandler(
                      title: message,
                      onRetry: () {
                        unawaited(
                          ref
                              .read(
                                sampleAllowancesViewModelProvider.notifier,
                              )
                              .loadInitial(),
                        );
                      },
                    ),
                    noInternet: () => NoInternetHandler(
                      onRetry: () {
                        unawaited(
                          ref
                              .read(
                                sampleAllowancesViewModelProvider.notifier,
                              )
                              .loadInitial(),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
