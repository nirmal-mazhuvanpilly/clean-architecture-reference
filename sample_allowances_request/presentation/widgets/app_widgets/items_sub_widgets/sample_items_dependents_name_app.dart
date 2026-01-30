import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/states/sample_request_create_api_status_states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/view_model/sample_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_request/presentation/widgets/sample_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleItemsDependentsNameApp extends StatelessWidget {
  SampleItemsDependentsNameApp({required this.formId, super.key});

  final String formId;

  final ProviderFamily<Set<String>, String>
  selectedPartyNumbersOnFormStructureChangeProvider = Provider.autoDispose
      .family<Set<String>, String>((ref, currentFormId) {
        // ✅ Rebuild only when forms are Added/Removed/Reordered
        final formIds = ref.watch(
          sampleRequestCreateViewModelProvider.select((s) => s.formIds),
        );

        // ✅ Read formsById without watching it (typing won’t rebuild)
        final formsById = ref.read(
          sampleRequestCreateViewModelProvider.select((s) => s.formsById),
        );

        return formIds
            .where((id) => id != currentFormId)
            .map((id) => formsById[id]?.dependentsName?.partyNumber)
            .whereType<String>()
            .toSet();
      });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final getDependentsNameDataState = ref.watch(
          sampleRequestCreateViewModelProvider.select(
            (s) => s.getDependentsNameData,
          ),
        );

        final (selectedDependentsName, dependentsNameError) = ref.watch(
          sampleRequestCreateViewModelProvider.select(
            (s) => (
              s.formsById[formId]?.dependentsName,
              s.formsById[formId]?.errors?.dependantsName,
            ),
          ),
        );

        final selectedPartyNumbers = ref.watch(
          selectedPartyNumbersOnFormStructureChangeProvider(formId),
        );

        final isLoading = getDependentsNameDataState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        final dependentsDataFilteredList = getDependentsNameDataState
            .whenOrNull(
              success: (data) => data.$1
                  ?.whereType<DependentsNameEntity>()
                  .where((d) => !selectedPartyNumbers.contains(d.partyNumber))
                  .toList(growable: false),
            );

        return SampleRequestDropdownTileApp<DependentsNameEntity?>(
          label: context.loc.sample_request_item_app_dependent_name,
          hint: context.loc.sample_request_item_app_select_dependent,
          isRequired: true,
          value: selectedDependentsName,
          isLoading: isLoading,
          errorText: dependentsNameError?.localized(
            context,
            requiredValue:
                context.loc.sample_request_item_app_dependent_name,
          ),
          items:
              dependentsDataFilteredList
                  ?.map(
                    (item) => DropdownItem<DependentsNameEntity?>(
                      label: item.name ?? '-',
                      value: item,
                    ),
                  )
                  .toList(growable: false) ??
              const [],
          onChanged: (value) {
            ref
                .read(sampleRequestCreateViewModelProvider.notifier)
                .updateField<DependentsNameEntity?>(
                  formId: formId,
                  value: value,
                  copyWith: (item, dependentsName) => item.copyWith(
                    dependentsName: dependentsName,
                    deservedAmount: dependentsName?.deservedAmount,
                  ),
                  clearError: (errors) =>
                      errors?.copyWith(dependantsName: null),
                );
          },
        );
      },
    );
  }
}
