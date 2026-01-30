import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/gen/assets.gen.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/view_model/sample_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/widgets/sample_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleRequestItemApp extends StatelessWidget {
  const SampleRequestItemApp({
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
                  SampleItemsAcademicYearApp(formId: formId),
                  SampleItemsDependentsNameApp(formId: formId),
                  SampleItemsUniversityNameApp(formId: formId),
                  SampleItemsClassNumberApp(formId: formId),
                  SampleItemsSemestersApp(formId: formId),
                  SampleItemsDeservedAmountApp(formId: formId),
                  SampleItemsPaidAmountApp(formId: formId),
                  SampleItemsInvoiceAmountApp(formId: formId),
                  SampleItemsInvoiceNumberApp(formId: formId),
                  SampleItemsAttachmentsApp(formId: formId),
                ],
              ),
            ),
          ),
        ],
      ),
      builder: (context, ref, child) {
        return SampleRequestCustomExpansionTile(
          title: context.loc
              .sample_request_item_app_dependent_index_information(
                index + 1,
              ),
          customIconWidget: GestureDetector(
            onTap: () {
              ref
                  .read(sampleRequestCreateViewModelProvider.notifier)
                  .removeForm(formId);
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
