import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/view_model/sample_allowances_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleUpdateRequestBottomBarApp extends ConsumerStatefulWidget {
  const SampleUpdateRequestBottomBarApp({
    required this.requestId,
    super.key,
  });

  final String requestId;

  @override
  ConsumerState<SampleUpdateRequestBottomBarApp> createState() =>
      _SampleUpdateRequestBottomBarAppState();
}

class _SampleUpdateRequestBottomBarAppState
    extends ConsumerState<SampleUpdateRequestBottomBarApp> {
  static const CnButtonDefaultStyle defaultStyle = CnButtonDefaultStyle();
  late final ProviderSubscription subscription;

  final Provider<bool> isSampleFormUnchangedProvider =
      Provider.autoDispose<bool>((ref) {
        final vm = ref.watch(sampleRequestUpdateViewModelProvider.notifier);
        // Watch state so this provider recomputes when forms change
        ref.watch(sampleRequestUpdateViewModelProvider);
        return vm.isFormUnchanged;
      });

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref
            .read(sampleRequestUpdateViewModelProvider.notifier)
            .getSampleDetailsData(widget.requestId),
      );
    });
    listenProvider();
  }

  @override
  void dispose() {
    subscription.close();
    super.dispose();
  }

  void listenProvider() {
    subscription = ref.listenManual<SampleRequestUpdateApiStatus<String?>>(
      sampleRequestUpdateViewModelProvider.select(
        (value) => value.updateSampleRequest,
      ),
      (
        previous,
        next,
      ) async {
        await next.maybeWhen(
          success: (data) async {
            await showCustomDialog<void>(
              context: context,
              barrierDismissible: false,
              builder: (context) => CnCustomDialog(
                title: data ?? '',
                buttonText: 'Done',
                onPressed: () async {
                  await context.goPopUntil(
                    (route) {
                      return route.settings.name == RouteNames.main ||
                          route.settings.name ==
                              RouteNames.sampleAllowancesListing;
                    },
                  );
                },
              ),
            );
            await ref
                .read(sampleAllowancesViewModelProvider.notifier)
                .loadInitial();
          },
          error: (message) {
            AppSnackBar.showError(context, message);
          },
          orElse: () {},
        );
      },
    );
  }

  bool _isLoadingState(SampleRequestUpdateApiStatus<dynamic> state) {
    return state.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CnKeyboardSlideFadeSwitcher(
      child: Row(
        children: [
          Expanded(
            child: CnCommonButton(
              style: defaultStyle.copyWith(
                backgroundColor: ColorPalette.cream100,
                textStyle: defaultStyle.textStyle.copyWith(
                  color: ColorPalette.black,
                ),
              ),
              model: ButtonModel(
                text: context.loc.sample_request_bottom_bar_app_cancel,
              ),
              onPressed: () {
                context.pop();
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                final (
                  getAcademicYearDataState,
                  getDependentsNameDataState,
                  updateAcademicYearData,
                  updateSampleRequestData,
                  deleteAttachmentData,
                  deleteDependentsData,
                ) = ref.watch(
                  sampleRequestUpdateViewModelProvider.select(
                    (s) => (
                      s.getAcademicYearData,
                      s.getDependentsNameData,
                      s.updateAcademicYearData,
                      s.updateSampleRequest,
                      s.deleteAttachmentData,
                      s.deleteDependentsData,
                    ),
                  ),
                );

                final isUpdateRequestLoading = [
                  updateSampleRequestData,
                ].any(_isLoadingState);

                final isDefendLoading = [
                  getAcademicYearDataState,
                  getDependentsNameDataState,
                  updateAcademicYearData,
                  updateSampleRequestData,
                  deleteAttachmentData,
                  deleteDependentsData,
                ].any(_isLoadingState);

                final isUnchanged = ref.watch(isSampleFormUnchangedProvider);

                return CnCommonButton(
                  isLoading: isUpdateRequestLoading,
                  style: CnButtonDefaultStyle(
                    backgroundColor: isUnchanged
                        ? ColorPalette.yellow
                        : ColorPalette.red,
                  ),
                  model: ButtonModel(
                    text: context
                        .loc
                        .sample_request_bottom_bar_app_update_request,
                  ),
                  onPressed: isDefendLoading
                      ? null
                      : () async {
                          await ref
                              .read(
                                sampleRequestUpdateViewModelProvider
                                    .notifier,
                              )
                              .submit(
                                onError:
                                    ({
                                      bool? pleaseChooseAcademicYear,
                                      bool? pleaseAddDependents,
                                    }) {
                                      if (pleaseChooseAcademicYear != null) {
                                        AppSnackBar.showError(
                                          context,
                                          context
                                              .loc
                                              .sample_request_item_app_please_select_academic_year,
                                        );
                                        return;
                                      }
                                      if (pleaseAddDependents != null) {
                                        AppSnackBar.showError(
                                          context,
                                          context
                                              .loc
                                              .sample_request_item_app_please_add_dependents,
                                        );
                                        return;
                                      }
                                      AppSnackBar.showError(
                                        context,
                                        context
                                            .loc
                                            .sample_request_item_app_please_fill_all,
                                      );
                                    },
                              );
                        },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
