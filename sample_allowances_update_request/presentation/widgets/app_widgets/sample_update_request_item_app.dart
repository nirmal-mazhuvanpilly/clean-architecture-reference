import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/gen/assets.gen.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_delete_dependent_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleUpdateRequestItemApp extends StatelessWidget {
  const SampleUpdateRequestItemApp({
    required this.formId,
    required this.index,
    super.key,
  });

  final String formId;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      child: Column(
        children: [
          Container(
            height: 1,
            width: double.maxFinite,
            color: ColorPalette.black08,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                spacing: 24,
                children: [
                  SampleUpdateItemsAcademicYearApp(formId: formId),
                  SampleUpdateItemsDependentsNameApp(formId: formId),
                  SampleUpdateItemsUniversityNameApp(formId: formId),
                  SampleUpdateItemsClassNumberApp(formId: formId),
                  SampleUpdateItemsSemestersApp(formId: formId),
                  SampleUpdateItemsDeservedAmountApp(formId: formId),
                  SampleUpdateItemsPaidAmountApp(formId: formId),
                  SampleUpdateItemsInvoiceAmountApp(formId: formId),
                  SampleUpdateItemsInvoiceNumberApp(formId: formId),
                  SampleUpdateItemsAttachmentsApp(formId: formId),
                ],
              ),
            ),
          ),
        ],
      ),
      builder: (context, ref, child) {
        final (isFromAPI, partyNumber) = ref.watch(
          sampleRequestUpdateViewModelProvider.select(
            (value) => (
              value.formsById[formId]?.isFromAPI,
              value.formsById[formId]?.partyNumber,
            ),
          ),
        );
        final deleteState = ref.watch(
          sampleUpdateRequestDeleteDependentViewModelProvider(
            partyNumber ?? '',
          ),
        );
        final isDeleting = deleteState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return SampleUpdateRequestCustomExpansionTile(
          title: context.loc
              .sample_request_item_app_dependent_index_information(
                index + 1,
              ),
          customIconWidget: isDeleting
              ? const SizedBox.square(
                  dimension: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: ColorPalette.red,
                  ),
                )
              : GestureDetector(
                  onTap: () async {
                    if (isFromAPI ?? true) {
                      await ref
                          .read(
                            sampleRequestUpdateViewModelProvider.notifier,
                          )
                          .deleteDependent(
                            formId: formId,
                            onSuccess: () {
                              AppSnackBar.showSuccess(
                                context,
                                context
                                    .loc
                                    .sample_request_form_view_app_attachment_removed,
                              );
                            },
                            onError: (message) {
                              AppSnackBar.showError(
                                context,
                                message,
                              );
                            },
                          );
                    } else {
                      ref
                          .read(
                            sampleRequestUpdateViewModelProvider.notifier,
                          )
                          .removeForm(formId);
                    }
                  },
                  child: SizedBox.square(
                    dimension: 24,
                    child: SvgPicture.asset(Assets.svg.trash),
                  ),
                ),
          expandedContent: child!,
        );
      },
    );
  }
}
