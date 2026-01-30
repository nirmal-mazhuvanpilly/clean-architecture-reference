import 'package:flutter/material.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/color_palette.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleUpdateRequestDropdownTileApp<T> extends StatelessWidget {
  const SampleUpdateRequestDropdownTileApp({
    required this.label,
    required this.items,
    super.key,
    this.value,
    this.hint,
    this.isRequired = false,
    this.isLoading = false,
    this.onChanged,
    this.errorText,
    this.isEnabled = true,
    this.selectedBuilder,
  });

  final T? value;
  final String label;
  final bool isRequired;
  final String? hint;
  final List<DropdownItem<T?>> items;
  final bool isLoading;
  final ValueChanged<T?>? onChanged;
  final String? errorText;
  final bool isEnabled;
  final Widget Function(BuildContext, DropdownItem<T?>?, {bool isOpen})?
  selectedBuilder;

  @override
  Widget build(BuildContext context) {
    return CnInfoCustomItemWithSuffixTile(
      label: label,
      suffixLabel: isRequired ? ' *' : null,
      child: CnCustomDropdown<T?>(
        enableSearch: true,
        value: value,
        items: items,
        onChanged: onChanged ?? (_) {},
        isLoading: isLoading,
        errorText: errorText,
        isEnabled: isEnabled,
        backgroundColor: isEnabled ? ColorPalette.white : ColorPalette.cream50,
        selectedBuilder:
            selectedBuilder ??
            (context, selectedItem, {bool isOpen = false}) {
              if (selectedItem?.value == null) {
                return Text(hint ?? context.loc.common_select);
              }
              return SizedBox(
                width: double.maxFinite,
                child: Text(
                  selectedItem?.label.capitalizeFirstLetter() ?? '',
                ),
              );
            },
        itemBuilder: (context, item, {bool isSelected = false}) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: SizedBox(
              width: double.maxFinite,
              child: Text(item.label.capitalizeFirstLetter()),
            ),
          );
        },
      ),
    );
  }
}
