import 'package:flutter/material.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';

class SampleUpdateRequestTextFieldTileApp extends StatelessWidget {
  const SampleUpdateRequestTextFieldTileApp({
    required this.label,
    required this.hint,
    super.key,
    this.value,
    this.isRequired = false,
    this.maxLines = 1,
    this.backgroundColor,
    this.validator,
    this.errorText,
    this.onChanged,
    this.readOnly = false,
    this.controller,
    this.keyboardType,
    this.textInputAction,
  });

  final String? value;
  final String label;
  final String hint;
  final bool isRequired;
  final int maxLines;
  final Color? backgroundColor;
  final String? Function(String?)? validator;
  final String? errorText;
  final void Function(String)? onChanged;
  final bool readOnly;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  static final CnTextFormFieldDefaultStyle defaultStyle =
      CnTextFormFieldDefaultStyle(
        borderColor: ColorPalette.black08,
        focusedBorderColor: ColorPalette.black08,
        backgroundColor: ColorPalette.cream50,
        cursorColor: ColorPalette.black40,
        textStyle: AppTypography.typo.roman14.copyWith(
          color: ColorPalette.black40,
          height: 24 / 14,
        ),
        hintStyle: AppTypography.typo.roman14.copyWith(
          color: ColorPalette.black40,
          height: 24 / 14,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return CnInfoCustomItemWithSuffixTile(
      label: label,
      suffixLabel: isRequired ? ' *' : null,
      child: CnCustomTextFormField(
        controller: controller,
        style: defaultStyle.copyWith(backgroundColor: backgroundColor),
        hintText: hint,
        maxLines: maxLines,
        validator: validator,
        errorText: errorText,
        onChanged: onChanged,
        readOnly: readOnly,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onTapOutside: (event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
      ),
    );
  }
}
