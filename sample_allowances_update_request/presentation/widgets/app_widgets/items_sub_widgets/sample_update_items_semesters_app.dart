import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sample_allowances/src/features/sample_allowances/domain/sample_allowances_domain.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/view_model/sample_update_request_create_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_update_request/presentation/widgets/sample_update_request_page_app_widgets.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_ui_widgets.dart';
import 'package:sample_allowances/src/utils/utils.dart';
import 'package:sample_allowances/src/utils/validators/validators.dart';

class SampleUpdateItemsSemestersApp extends StatelessWidget {
  const SampleUpdateItemsSemestersApp({required this.formId, super.key});

  final String formId;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final (
          selectedSemester,
          semesterError,
        ) = ref.watch(
          sampleRequestUpdateViewModelProvider.select((s) {
            final form = s.formsById[formId];
            return (
              form?.semester,
              form?.errors?.semester,
            );
          }),
        );
        return SampleUpdateRequestDropdownTileApp<SemestersEntity?>(
          label: context.loc.sample_request_item_app_semesters,
          hint: context.loc.sample_request_item_app_select_semester,
          isRequired: true,
          value: selectedSemester,
          errorText: semesterError?.localized(
            context,
            requiredValue: context.loc.sample_request_item_app_semesters,
          ),
          items: const [
            DropdownItem<SemestersEntity?>(
              label: 'All',
              value: SemestersEntity(
                id: '4',
                name: 'All',
                value: 'Semester4',
              ),
            ),
            DropdownItem<SemestersEntity?>(
              label: 'Semester 1',
              value: SemestersEntity(
                id: '1',
                name: 'Semester 1',
                value: 'Semester1',
              ),
            ),
            DropdownItem<SemestersEntity?>(
              label: 'Semester 2',
              value: SemestersEntity(
                id: '2',
                name: 'Semester 2',
                value: 'Semester2',
              ),
            ),
            DropdownItem<SemestersEntity?>(
              label: 'Semester 3',
              value: SemestersEntity(
                id: '3',
                name: 'Semester 3',
                value: 'Semester3',
              ),
            ),
          ],
          onChanged: (value) {
            ref
                .read(
                  sampleRequestUpdateViewModelProvider.notifier,
                )
                .updateField<SemestersEntity?>(
                  formId: formId,
                  value: value,
                  copyWith: (item, semester) =>
                      item.copyWith(semester: semester),
                  clearError: (errors) => errors?.copyWith(semester: null),
                );
          },
        );
      },
    );
  }
}
