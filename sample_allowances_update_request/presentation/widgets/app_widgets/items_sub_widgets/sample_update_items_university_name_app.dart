import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleUpdateItemsUniversityNameApp extends HookConsumerWidget {
  const SampleUpdateItemsUniversityNameApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (universityName, universityNameError) = ref.watch(
      sampleRequestUpdateViewModelProvider.select((s) {
        final form = s.formsById[formId];
        return (
          form?.universityName,
          form?.errors?.universityName,
        );
      }),
    );
    final controller = useTextEditingController(text: universityName);

    useEffect(() {
      final newText = universityName ?? '';

      if (controller.text != newText) {
        controller.value = controller.value.copyWith(
          text: newText,
          selection: TextSelection.collapsed(offset: newText.length),
          composing: TextRange.empty,
        );
      }
      return null;
    }, [universityName]);

    return SampleUpdateRequestTextFieldTileApp(
      controller: controller,
      value: universityName,
      label: context.loc.sample_request_item_app_university_name,
      hint: context.loc.sample_request_item_app_enter_university_name,
      isRequired: true,
      backgroundColor: ColorPalette.white,
      errorText: universityNameError?.localized(
        context,
        requiredValue: context.loc.sample_request_item_app_university_name,
      ),
      onChanged: (value) {
        ref
            .read(
              sampleRequestUpdateViewModelProvider.notifier,
            )
            .updateField<String>(
              formId: formId,
              value: value,
              copyWith: (item, universityName) =>
                  item.copyWith(universityName: universityName),
              clearError: (errors) => errors?.copyWith(universityName: null),
            );
      },
    );
  }
}
