import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/view_model/sample_request_create_view_model.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleItemsAttachmentsApp extends StatelessWidget {
  const SampleItemsAttachmentsApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = const CnButtonDefaultStyle().copyWith(
      height: 30,
      width: 85,
      textStyle: context.zTypo.medium14.copyWith(
        color: context.zColors.primary,
      ),
      borderColor: ColorPalette.primaryColor,
      borderWidth: 1,
      borderRadius: 8,
      backgroundColor: ColorPalette.white,
      splashColor: ColorPalette.primaryColor5,
      highlightColor: ColorPalette.primaryColor10,
    );

    return CnInfoCustomItemWithSuffixTile(
      label: context.loc.sample_request_item_app_attachment,
      suffixLabel: ' *',
      child: Consumer(
        builder: (context, ref, child) {
          final (attachments, attachmentsError) = ref.watch(
            sampleRequestCreateViewModelProvider.select((s) {
              final form = s.formsById[formId];
              return (
                form?.attachments,
                form?.errors?.attachments,
              );
            }),
          );
          return attachments == null
              ? CnAnimatedTappableContainer(
                  errorText: attachmentsError?.localized(
                    context,
                    requiredValue:
                        context.loc.sample_request_item_app_attachment,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          context
                              .loc
                              .sample_request_item_app_upload_document,
                          style: context.zTypo.medium14.copyWith(
                            color: context.zColors.black40,
                          ),
                        ),
                      ),
                      Flexible(
                        child: CnCommonButton(
                          model: ButtonModel(
                            text: context.loc.sample_request_item_app_upload,
                          ),
                          onPressed: () async {
                            final result = await FilePicker.platform
                                .pickFiles();
                            if (result != null) {
                              final filePath = result.files.single.path!;
                              final file = File(filePath);
                              ref
                                  .read(
                                    sampleRequestCreateViewModelProvider
                                        .notifier,
                                  )
                                  .updateField<File>(
                                    formId: formId,
                                    value: file,
                                    copyWith: (item, attachment) =>
                                        item.copyWith(
                                          attachments: [
                                            ...?attachments,
                                            attachment,
                                          ],
                                        ),
                                    clearError: (errors) =>
                                        errors?.copyWith(attachments: null),
                                  );
                            }
                          },
                          style: buttonStyle,
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  spacing: 10,
                  children: [
                    ...List.generate(
                      attachments.length,
                      (attachmentIndex) {
                        return CnAnimatedTappableContainer(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  attachments
                                      .elementAt(attachmentIndex)
                                      .path
                                      .split('/')
                                      .last,
                                  style: context.zTypo.medium14.copyWith(
                                    color: context.zColors.black40,
                                  ),
                                ),
                              ),
                              Flexible(
                                child: CnCommonButton(
                                  model: ButtonModel(
                                    text: context
                                        .loc
                                        .sample_request_item_app_remove,
                                  ),

                                  onPressed: () async {
                                    ref
                                        .read(
                                          sampleRequestCreateViewModelProvider
                                              .notifier,
                                        )
                                        .updateField<int>(
                                          formId: formId, // ✅ itemIndex
                                          value:
                                              attachmentIndex, // ✅ attachmentIndex
                                          copyWith: (item, removeIndex) {
                                            final updated = [
                                              ...?item.attachments,
                                            ];

                                            if (removeIndex >= 0 &&
                                                removeIndex < updated.length) {
                                              updated.removeAt(removeIndex);
                                            }

                                            // optional: set null if empty
                                            return item.copyWith(
                                              attachments: updated.isEmpty
                                                  ? null
                                                  : updated,
                                            );
                                          },
                                          clearError: (errors) => errors
                                              ?.copyWith(attachments: null),
                                        );
                                  },
                                  style: buttonStyle.copyWith(
                                    backgroundColor: ColorPalette.red,
                                    borderColor: ColorPalette.red,
                                    textStyle: context.zTypo.medium14.copyWith(
                                      color: context.zColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    CnAnimatedTappableContainer(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              context
                                  .loc
                                  .sample_request_item_app_upload_document,
                              style: context.zTypo.medium14.copyWith(
                                color: context.zColors.black40,
                              ),
                            ),
                          ),
                          Flexible(
                            child: CnCommonButton(
                              model: ButtonModel(
                                text: context
                                    .loc
                                    .sample_request_item_app_upload,
                              ),
                              onPressed: () async {
                                final result = await FilePicker.platform
                                    .pickFiles();
                                if (result != null) {
                                  final filePath = result.files.single.path!;
                                  final file = File(filePath);
                                  ref
                                      .read(
                                        sampleRequestCreateViewModelProvider
                                            .notifier,
                                      )
                                      .updateField<File>(
                                        formId: formId,
                                        value: file,
                                        copyWith: (item, attachment) =>
                                            item.copyWith(
                                              attachments: [
                                                ...attachments,
                                                attachment,
                                              ],
                                            ),
                                        clearError: (errors) =>
                                            errors?.copyWith(attachments: null),
                                      );
                                }
                              },
                              style: buttonStyle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}
