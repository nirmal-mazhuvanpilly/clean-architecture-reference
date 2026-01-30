import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleUpdateItemsInvoiceNumberApp extends HookConsumerWidget {
  const SampleUpdateItemsInvoiceNumberApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (invoiceNumber, invoiceNumberError) = ref.watch(
      sampleRequestUpdateViewModelProvider.select(
        (s) {
          final form = s.formsById[formId];
          return (
            form?.invoiceNumber,
            form?.errors?.invoiceNumber,
          );
        },
      ),
    );
    final controller = useTextEditingController(text: invoiceNumber);

    useEffect(() {
      final newText = invoiceNumber ?? '';

      if (controller.text != newText) {
        controller.value = controller.value.copyWith(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
          composing: TextRange.empty,
        );
      }
      return null;
    }, [invoiceNumber]);

    return SampleUpdateRequestTextFieldTileApp(
      controller: controller,
      value: invoiceNumber,
      label: context.loc.sample_details_info_app_enter_invoice_number,
      hint: context.loc.sample_request_item_app_enter_amount,
      isRequired: true,
      backgroundColor: ColorPalette.white,
      errorText: invoiceNumberError?.localized(
        context,
        requiredValue: context.loc.sample_details_info_app_invoice_number,
      ),
      onChanged: (value) {
        ref
            .read(
              sampleRequestUpdateViewModelProvider.notifier,
            )
            .updateField<String>(
              formId: formId,
              value: value,
              copyWith: (item, invoiceNumber) =>
                  item.copyWith(invoiceNumber: invoiceNumber),
              clearError: (errors) => errors?.copyWith(invoiceNumber: null),
            );
      },
    );
  }
}
