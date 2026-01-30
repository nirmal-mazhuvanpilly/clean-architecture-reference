import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/sample_request_update_api_status_states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleUpdateItemsAcademicYearApp extends StatelessWidget {
  const SampleUpdateItemsAcademicYearApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final (
          getAcademicYearDataState,
          selectedAcademicYear,
          academicYearError,
        ) = ref.watch(
          sampleRequestUpdateViewModelProvider.select(
            (s) => (
              s.getAcademicYearData,
              s.academicYear,
              s.formsById[formId]?.errors?.academicYear,
            ),
          ),
        );
        final academicsDataList = getAcademicYearDataState.whenOrNull(
          success: (data) => data,
        );
        final isLoading = getAcademicYearDataState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return SampleUpdateRequestDropdownTileApp<AcademicYearEntity?>(
          label: context.loc.sample_request_item_app_academic_year,
          hint: context.loc.sample_request_item_app_select_year,
          isRequired: true,
          value: selectedAcademicYear,
          isLoading: isLoading,
          isEnabled: false,
          errorText: academicYearError?.localized(
            context,
            requiredValue: context.loc.sample_request_item_app_academic_year,
          ),

          items:
              academicsDataList
                  ?.map(
                    (item) => DropdownItem<AcademicYearEntity?>(
                      label: item?.academicYear ?? '-',
                      value: item,
                    ),
                  )
                  .toList() ??
              [],
          onChanged: (value) {
            ref
                .read(
                  sampleRequestUpdateViewModelProvider.notifier,
                )
                .updateAcademicYear(value: value);
          },
        );
      },
    );
  }
}
