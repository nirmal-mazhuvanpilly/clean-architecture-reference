import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/view_model/sample_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/widgets/sample_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleItemsInvoiceAmountApp extends HookConsumerWidget {
  const SampleItemsInvoiceAmountApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (invoiceAmount, invoiceAmountError, deservedAmount) = ref.watch(
      sampleRequestCreateViewModelProvider.select((s) {
        final form = s.formsById[formId];
        return (
          form?.invoiceAmount,
          form?.errors?.invoiceAmount,
          form?.deservedAmount,
        );
      }),
    );
    final controller = useTextEditingController(text: invoiceAmount);

    useEffect(() {
      final newText = invoiceAmount ?? '';

      if (controller.text != newText) {
        controller.value = controller.value.copyWith(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
          composing: TextRange.empty,
        );
      }
      return null;
    }, [invoiceAmount]);

    return SampleRequestTextFieldTileApp(
      controller: controller,
      value: invoiceAmount,
      label: context.loc.sample_request_item_app_invoice_receipt_amount,
      hint: context.loc.sample_request_item_app_enter_amount,
      isRequired: true,
      backgroundColor: ColorPalette.white,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      validator: (value) {
        final error =
            const CompositeValidator<MaxInvoiceAmountArgs?>(
              [
                MaxInvoiceAmountValidator(),
              ],
            ).validate(
              MaxInvoiceAmountArgs(
                invoiceAmount: value,
                deservedAmount: deservedAmount,
              ),
            );
        return error?.localized(
          context,
          requiredValue:
              context.loc.sample_request_item_app_invoice_receipt_amount,
        );
      },
      errorText: invoiceAmountError?.localized(
        context,
        requiredValue:
            context.loc.sample_request_item_app_invoice_receipt_amount,
      ),
      onChanged: (value) {
        ref
            .read(
              sampleRequestCreateViewModelProvider.notifier,
            )
            .updateField<String>(
              formId: formId,
              value: value,
              copyWith: (item, invoiceAmount) => item.copyWith(
                invoiceAmount: invoiceAmount,
                paidAmountReserved: invoiceAmount,
              ),
              clearError: (errors) => errors?.copyWith(invoiceAmount: null),
            );
      },
    );
  }
}
