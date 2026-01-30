import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/pending_approvals/presentation/state/pending_request_list_api_status_states.dart';
import 'package:sample_allowances/src/features/pending_approvals/presentation/view_model/pending_request_list_view_model.dart';
import 'package:sample_allowances/src/internals/enums/controller_name_enum.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/styles/app_widget_styles.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

const buttonStyle = CnButtonDefaultStyle();

final _whiteTextFieldStyle = CnTextFormFieldDefaultStyle(
  borderColor: ColorPalette.black08,
  focusedBorderColor: ColorPalette.black08,
  cursorColor: ColorPalette.black40,
  textStyle: AppTypography.typo.roman14.copyWith(
    color: ColorPalette.black,
    height: 24 / 14,
  ),
  hintStyle: AppTypography.typo.roman14.copyWith(
    color: ColorPalette.black40,
    height: 24 / 14,
  ),
);

class SampleDetailsApproveRejectApp extends ConsumerStatefulWidget {
  const SampleDetailsApproveRejectApp({
    required this.requestId,
    super.key,
  });

  final String requestId;

  @override
  ConsumerState<SampleDetailsApproveRejectApp> createState() =>
      _SampleDetailsApproveRejectAppState();
}

class _SampleDetailsApproveRejectAppState
    extends ConsumerState<SampleDetailsApproveRejectApp> {
  late final ProviderSubscription subscription;
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    listenProvider();
  }

  @override
  void dispose() {
    subscription.close();
    _commentController.dispose();
    super.dispose();
  }

  void listenProvider() {
    subscription = ref.listenManual<PendingRequestListApiStatus<String?>>(
      pendingRequestListViewModelProvider.select(
        (state) => state.approveRejectData,
      ),
      (previous, next) async {
        final state = ref.read(pendingRequestListViewModelProvider);
        await next.when(
          initial: () {},
          loading: () {},
          success: (message) async {
            final successMessage = context.getApprovalSuccessMessage(
              controllerName: state.currentControllerName,
              action: state.currentAction,
            );
            await showCustomDialog<void>(
              context: context,
              builder: (context) => CnCustomDialog(
                title: message ?? successMessage,
                buttonText:
                    context.loc.sample_details_approve_reject_app_done,
                onPressed: () async {
                  if (!context.mounted) return;
                  await context.goPopUntil(
                    (route) {
                      return route.settings.name ==
                              RouteNames.pendingApprovals ||
                          route.settings.name == RouteNames.main;
                    },
                  );
                },
              ),
            );
          },
          error: (message) async {
            AppSnackBar.showError(context, message);
          },
          noInternet: () {
            AppSnackBar.showError(
              context,
              context.loc.no_internet_handler_offline,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(pendingRequestListViewModelProvider);

    final isApproveLoading =
        state.approveRejectData.maybeWhen(
          loading: () => true,
          orElse: () => false,
        ) &&
        state.currentRequestId == widget.requestId &&
        state.currentAction == 'approve';

    final isRejectLoading =
        state.approveRejectData.maybeWhen(
          loading: () => true,
          orElse: () => false,
        ) &&
        state.currentRequestId == widget.requestId &&
        state.currentAction == 'reject';

    final isChangeLoading =
        state.approveRejectData.maybeWhen(
          loading: () => true,
          orElse: () => false,
        ) &&
        state.currentRequestId == widget.requestId &&
        state.currentAction == 'change';

    return Column(
      children: [
        CnCustomTextFormField(
          controller: _commentController,
          style: _whiteTextFieldStyle,
          hintText: context.loc.task_management_details_add_comment,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Flexible(
              child: CnCommonButton(
                isLoading: isApproveLoading,
                onPressed:
                    isApproveLoading || isRejectLoading || isChangeLoading
                    ? null
                    : () async {
                        await ref
                            .read(pendingRequestListViewModelProvider.notifier)
                            .approveRequest(
                              requestId: widget.requestId,
                              controllerName:
                                  ControllerName.sampleAllowances.value,
                              comment: _commentController.text,
                            );
                      },
                style: buttonStyle.copyWith(
                  backgroundColor: ColorPalette.green,
                  textStyle: context.zTypo.medium16.copyWith(
                    color: ColorPalette.white,
                  ),
                ),
                model: ButtonModel(
                  text:
                      context.loc.sample_details_approve_reject_app_approve,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: CnCommonButton(
                isLoading: isRejectLoading,
                onPressed:
                    isApproveLoading || isRejectLoading || isChangeLoading
                    ? null
                    : () async {
                        await ref
                            .read(pendingRequestListViewModelProvider.notifier)
                            .rejectRequest(
                              requestId: widget.requestId,
                              controllerName:
                                  ControllerName.sampleAllowances.value,
                              comment: _commentController.text,
                            );
                      },
                style: buttonStyle.copyWith(
                  backgroundColor: ColorPalette.red,
                  textStyle: context.zTypo.medium16.copyWith(
                    color: ColorPalette.white,
                  ),
                ),
                model: ButtonModel(
                  text: context.loc.sample_details_approve_reject_app_reject,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: CnCommonButton(
                isLoading: isChangeLoading,
                onPressed:
                    isApproveLoading || isRejectLoading || isChangeLoading
                    ? null
                    : () async {
                        await ref
                            .read(pendingRequestListViewModelProvider.notifier)
                            .changeRequest(
                              requestId: widget.requestId,
                              controllerName:
                                  ControllerName.sampleAllowances.value,
                              comment: _commentController.text,
                            );
                      },
                style: buttonStyle.copyWith(
                  backgroundColor: ColorPalette.orange.withValues(alpha: .8),
                  textStyle: context.zTypo.medium16.copyWith(
                    color: ColorPalette.white,
                  ),
                ),
                model: ButtonModel(
                  text: context.loc.my_pending_approvals_change,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
