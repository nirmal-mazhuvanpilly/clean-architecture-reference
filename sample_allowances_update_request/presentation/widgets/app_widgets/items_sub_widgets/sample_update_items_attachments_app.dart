import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_delete_attachment_view_model.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleUpdateItemsAttachmentsApp extends StatelessWidget {
  const SampleUpdateItemsAttachmentsApp({required this.formId, super.key});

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
          final (attachments, newAttachments, attachmentsError) = ref.watch(
            sampleRequestUpdateViewModelProvider.select((s) {
              final form = s.formsById[formId];
              return (
                form?.attachments,
                form?.newAttachments,
                form?.errors?.attachments,
              );
            }),
          );
          return ((attachments == null || attachments.isEmpty) &&
                  (newAttachments == null || newAttachments.isEmpty))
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
                      _UploadToNewAttachments(
                        formId: formId,
                        newAttachments: newAttachments,
                        buttonStyle: buttonStyle,
                      ),
                    ],
                  ),
                )
              : Column(
                  spacing: 10,
                  children: [
                    _ExistingAttachments(
                      formId: formId,
                      buttonStyle: buttonStyle,
                      attachments: attachments,
                    ),
                    _NewAttachments(
                      formId: formId,
                      buttonStyle: buttonStyle,
                      newAttachments: newAttachments,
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
                          _UploadToNewAttachments(
                            formId: formId,
                            newAttachments: newAttachments,
                            buttonStyle: buttonStyle,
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

class _UploadToNewAttachments extends ConsumerWidget {
  const _UploadToNewAttachments({
    required this.formId,
    required this.newAttachments,
    required this.buttonStyle,
  });

  final String formId;
  final List<SampleDependenceAttachmentsEntity>? newAttachments;
  final CnButtonDefaultStyle buttonStyle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Flexible(
      child: CnCommonButton(
        model: ButtonModel(
          text: context.loc.sample_request_item_app_upload,
        ),
        onPressed: () async {
          final result = await FilePicker.platform.pickFiles();
          if (result != null) {
            final filePath = result.files.single.path!;
            final file = File(filePath);
            ref
                .read(
                  sampleRequestUpdateViewModelProvider.notifier,
                )
                .updateField<SampleDependenceAttachmentsEntity>(
                  formId: formId,
                  value: SampleDependenceAttachmentsEntity(
                    attachmentFile: file,
                  ),
                  copyWith: (item, newAttachment) => item.copyWith(
                    newAttachments: [
                      ...?newAttachments,
                      newAttachment,
                    ],
                  ),
                  clearError: (errors) => errors?.copyWith(attachments: null),
                );
          }
        },
        style: buttonStyle,
      ),
    );
  }
}

class _ExistingAttachments extends ConsumerWidget {
  const _ExistingAttachments({
    required this.formId,
    required this.buttonStyle,
    required this.attachments,
  });

  final String formId;
  final List<SampleDependenceAttachmentsEntity>? attachments;
  final CnButtonDefaultStyle buttonStyle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      spacing: 10,
      children: [
        ...List.generate(
          attachments?.length ?? 0,
          (attachmentIndex) {
            return CnAnimatedTappableContainer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      attachments
                              ?.elementAt(attachmentIndex)
                              .attachmentFile
                              ?.path
                              .split('/')
                              .last ??
                          '',
                      style: context.zTypo.medium14.copyWith(
                        color: context.zColors.black40,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Builder(
                      builder: (context) {
                        final documentId =
                            attachments
                                ?.elementAt(attachmentIndex)
                                .documentId ??
                            '';
                        final deleteState = ref.watch(
                          sampleUpdateRequestDeleteAttachmentViewModelProvider(
                            documentId,
                          ),
                        );
                        final isDeleting = deleteState.maybeWhen(
                          loading: () => true,
                          orElse: () => false,
                        );
                        return CnCommonButton(
                          isLoading: isDeleting,
                          model: ButtonModel(
                            text: context.loc.sample_request_item_app_remove,
                          ),
                          onPressed: () async {
                            await ref
                                .read(
                                  sampleRequestUpdateViewModelProvider
                                      .notifier,
                                )
                                .deleteAttachmentByDocumentID(
                                  formId: formId,
                                  documentId: documentId,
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
                          },
                          style: buttonStyle.copyWith(
                            backgroundColor: ColorPalette.red,
                            borderColor: ColorPalette.red,
                            textStyle: context.zTypo.medium14.copyWith(
                              color: context.zColors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _NewAttachments extends ConsumerWidget {
  const _NewAttachments({
    required this.formId,
    required this.buttonStyle,
    required this.newAttachments,
  });

  final String formId;
  final List<SampleDependenceAttachmentsEntity>? newAttachments;
  final CnButtonDefaultStyle buttonStyle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      spacing: 10,
      children: [
        ...List.generate(
          newAttachments?.length ?? 0,
          (newAttachmentIndex) {
            return CnAnimatedTappableContainer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      newAttachments
                              ?.elementAt(newAttachmentIndex)
                              .attachmentFile
                              ?.path
                              .split('/')
                              .last ??
                          '',
                      style: context.zTypo.medium14.copyWith(
                        color: context.zColors.black40,
                      ),
                    ),
                  ),
                  Flexible(
                    child: CnCommonButton(
                      model: ButtonModel(
                        text: context.loc.sample_request_item_app_remove,
                      ),

                      onPressed: () async {
                        ref
                            .read(
                              sampleRequestUpdateViewModelProvider.notifier,
                            )
                            .updateField<int>(
                              formId: formId,
                              value:
                                  newAttachmentIndex, // ✅ new attachmentIndex
                              copyWith: (item, removeIndex) {
                                final updated = [
                                  ...?item.newAttachments,
                                ];

                                if (removeIndex >= 0 &&
                                    removeIndex < updated.length) {
                                  updated.removeAt(removeIndex);
                                }

                                // optional: set null if empty
                                return item.copyWith(
                                  newAttachments: updated.isEmpty
                                      ? null
                                      : updated,
                                );
                              },
                              clearError: (errors) =>
                                  errors?.copyWith(attachments: null),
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
      ],
    );
  }
}
