import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/view_model/sample_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/widgets/sample_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleRequestFormViewApp extends StatefulWidget {
  const SampleRequestFormViewApp({
    super.key,
  });

  @override
  State<SampleRequestFormViewApp> createState() =>
      _SampleRequestFormViewAppState();
}

class _SampleRequestFormViewAppState
    extends State<SampleRequestFormViewApp> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ).copyWith(bottom: 0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      context.loc.sample_request_form_view_app_new_request,
                      style: context.zTypo.heavy18,
                    ),
                  ),
                  Flexible(
                    child: Consumer(
                      builder: (context, ref, child) {
                        final (
                          getAcademicYearDataState,
                          getDependentsNameDataState,
                        ) = ref.watch(
                          sampleRequestCreateViewModelProvider.select(
                            (s) => (
                              s.getAcademicYearData,
                              s.getDependentsNameData,
                            ),
                          ),
                        );
                        final isLoading =
                            getAcademicYearDataState.maybeWhen(
                              loading: () => true,
                              orElse: () => false,
                            ) ||
                            getDependentsNameDataState.maybeWhen(
                              loading: () => true,
                              orElse: () => false,
                            );
                        return CnCommonButton(
                          model: ButtonModel(
                            text: context
                                .loc
                                .sample_request_form_view_app_add_dependent,
                          ),
                          style: const CnButtonDefaultStyle().copyWith(
                            height: 42,
                            width: 143,
                            textStyle: context.zTypo.medium14.copyWith(
                              color: context.zColors.primary,
                            ),
                            borderColor: ColorPalette.primaryColor,
                            borderWidth: 1,
                            borderRadius: 8,
                            backgroundColor: ColorPalette.white,
                            splashColor: ColorPalette.primaryColor5,
                            highlightColor: ColorPalette.primaryColor10,
                          ),
                          onPressed: isLoading
                              ? null
                              : () async {
                                  await ref
                                      .read(
                                        sampleRequestCreateViewModelProvider
                                            .notifier,
                                      )
                                      .addToList(
                                        onError:
                                            ({
                                              bool? isLimitExceeded,
                                              bool? pleaseChooseAcademicYear,
                                            }) {
                                              if (pleaseChooseAcademicYear !=
                                                  null) {
                                                AppSnackBar.showError(
                                                  context,
                                                  context
                                                      .loc
                                                      .sample_request_item_app_please_select_academic_year,
                                                );
                                                return;
                                              }

                                              if (isLimitExceeded != null) {
                                                AppSnackBar.showError(
                                                  context,
                                                  context
                                                      .loc
                                                      .sample_request_item_app_limit_exceeded,
                                                );
                                                return;
                                              }

                                              // if all are null OR both false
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
              const SampleRequestAcademicYearApp(),
              const SizedBox(height: 12),
              Expanded(
                child: Consumer(
                  builder: (context, ref, child) {
                    final formIds = ref.watch(
                      sampleRequestCreateViewModelProvider.select(
                        (s) => s.formIds,
                      ),
                    );
                    return ListView.separated(
                      padding: const EdgeInsets.only(top: 10, bottom: 50),
                      itemCount: formIds.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final formId = formIds[index];
                        return KeyedSubtree(
                          child: SampleRequestItemApp(
                            key: ValueKey(formId),
                            formId: formId,
                            index: index,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Consumer(
          builder: (context, ref, child) {
            final (
              updateAcademicYearData,
              getDependentsNameDataState,
            ) = ref.watch(
              sampleRequestCreateViewModelProvider.select(
                (s) => (
                  s.updateAcademicYearData,
                  s.getDependentsNameData,
                ),
              ),
            );

            final isLoading =
                updateAcademicYearData.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                ) ||
                getDependentsNameDataState.maybeWhen(
                  loading: () => true,
                  orElse: () => false,
                );
            return isLoading
                ? const ColoredBox(
                    color: ColorPalette.black10,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                : const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
