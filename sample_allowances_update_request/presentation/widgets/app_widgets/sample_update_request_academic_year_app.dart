import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/states/sample_request_update_api_status_states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/utils/core_widgets/core_widgets.dart';
import 'package:sample_allowances/src/utils/extensions/extensions.dart';

class SampleUpdateRequestAcademicYearApp extends ConsumerStatefulWidget {
  const SampleUpdateRequestAcademicYearApp({super.key});

  @override
  ConsumerState<SampleUpdateRequestAcademicYearApp> createState() =>
      _SampleUpdateRequestAcademicYearAppState();
}

class _SampleUpdateRequestAcademicYearAppState
    extends ConsumerState<SampleUpdateRequestAcademicYearApp> {
  late final ProviderSubscription subscription;

  @override
  void initState() {
    super.initState();
    listenProvider();
  }

  @override
  void dispose() {
    subscription.close();
    super.dispose();
  }

  void listenProvider() {
    subscription = ref
        .listenManual<
          SampleRequestUpdateApiStatus<
            (List<DependentsNameEntity?>?, String?)
          >
        >(
          sampleRequestUpdateViewModelProvider.select(
            (value) => value.getDependentsNameData,
          ),
          (
            previous,
            next,
          ) async {
            await next.maybeWhen(
              success: (data) async {},
              error: (message) {
                AppSnackBar.showError(context, message);
              },
              orElse: () {},
            );
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final (
          getAcademicYearDataState,
          selectedAcademicYear,
          isEnabled,
        ) = ref.watch(
          sampleRequestUpdateViewModelProvider.select(
            (s) => (
              s.getAcademicYearData,
              s.academicYear,
              s.formIds.isEmpty,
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
          label: '',
          hint: context.loc.sample_request_item_app_select_academic_year,
          value: selectedAcademicYear,
          isLoading: isLoading,
          isEnabled: isEnabled,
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
