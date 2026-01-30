import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_listing/presentation/view_model/sample_allowances_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/view_model/sample_request_create_view_model.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleRequestBottomBarApp extends ConsumerStatefulWidget {
  const SampleRequestBottomBarApp({
    super.key,
  });

  @override
  ConsumerState<SampleRequestBottomBarApp> createState() =>
      _SampleRequestBottomBarAppState();
}

class _SampleRequestBottomBarAppState
    extends ConsumerState<SampleRequestBottomBarApp> {
  static const CnButtonDefaultStyle defaultStyle = CnButtonDefaultStyle();
  late final ProviderSubscription subscription;

  @override
  void initState() {
    super.initState();
    listenProvider();
  }

  @override
  void dispose() {
    subscription.close();
    super.dispose();
  }

  void listenProvider() {
    subscription = ref.listenManual<SampleRequestCreateApiStatus<String?>>(
      sampleRequestCreateViewModelProvider.select(
        (value) => value.createSampleRequest,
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
                title:
                    '${data ?? ''
                            '-'} - ${context.loc.sample_request_item_app_request_created_successfully}',
                buttonText: 'Done',
                onPressed: () async {
                  await context.goPopUntil(
                    (route) {
                      return route.settings.name ==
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
                final isLoading = ref.watch(
                  sampleRequestCreateViewModelProvider.select(
                    (state) => state.createSampleRequest.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    ),
                  ),
                );
                return CnCommonButton(
                  isLoading: isLoading,
                  model: ButtonModel(
                    text: context
                        .loc
                        .sample_request_bottom_bar_app_submit_request,
                  ),
                  onPressed: isLoading
                      ? null
                      : () async {
                          await ref
                              .read(
                                sampleRequestCreateViewModelProvider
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
