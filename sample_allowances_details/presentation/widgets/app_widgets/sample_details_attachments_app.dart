import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sample_allowances/gen/assets.gen.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleDetailsAttachmentsApp extends StatelessWidget {
  const SampleDetailsAttachmentsApp({
    super.key,
    this.attachments,
  });

  final List<SampleDependenceAttachmentsEntity?>? attachments;

  @override
  Widget build(BuildContext context) {
    return CnInfoCustomItemTile(
      label: context.loc.sample_details_attachments_app_attachment,
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          ...List.generate(
            attachments?.length ?? 0,
            (index) {
              final attachment = attachments?[index];
              final fileName = [
                attachment?.fileName,
                attachment?.fileType,
              ].whereType<String>().join('.');

              return InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  unawaited(
                    context.goPushNamed(
                      RouteNames.sampleDetailsFileViewer,
                      extra: {
                        'base64String': attachment?.attachmentLink,
                        'fileName': fileName,
                      },
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: ColorPalette.black12,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          fileName,
                          style: context.zTypo.roman14.copyWith(
                            color: context.zColors.black70,
                          ),
                        ),
                      ),
                      SizedBox.square(
                        dimension: 20,
                        child: SvgPicture.asset(
                          Assets.svg.eye,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
