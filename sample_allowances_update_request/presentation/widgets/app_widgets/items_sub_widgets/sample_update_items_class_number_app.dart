import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleUpdateItemsClassNumberApp extends HookConsumerWidget {
  const SampleUpdateItemsClassNumberApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (classNumber, classNumberError) = ref.watch(
      sampleRequestUpdateViewModelProvider.select((s) {
        final form = s.formsById[formId];
        return (
          form?.classNumber,
          form?.errors?.classNumber,
        );
      }),
    );
    final controller = useTextEditingController(text: classNumber);

    useEffect(() {
      final newText = classNumber ?? '';

      if (controller.text != newText) {
        controller.value = controller.value.copyWith(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
          composing: TextRange.empty,
        );
      }
      return null;
    }, [classNumber]);

    return SampleUpdateRequestTextFieldTileApp(
      controller: controller,
      value: classNumber,
      label: context.loc.sample_request_item_app_class_number,
      hint: context.loc.sample_request_item_app_enter_class_number,
      isRequired: true,
      backgroundColor: ColorPalette.white,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      errorText: classNumberError?.localized(
        context,
        requiredValue: context.loc.sample_request_item_app_class_number,
      ),
      onChanged: (value) {
        ref
            .read(
              sampleRequestUpdateViewModelProvider.notifier,
            )
            .updateField<String>(
              formId: formId,
              value: value,
              copyWith: (item, classNumber) =>
                  item.copyWith(classNumber: classNumber),
              clearError: (errors) => errors?.copyWith(classNumber: null),
            );
      },
    );
  }
}
