import 'package:flutter/material.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/state/university_allowances_details_states.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/view_models/sample_allowances_details_view_model.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/widgets/app_widgets/sample_details_dependents_expansion_tile_app.dart';
import 'package:sample_allowances/src/features/sample_allowances/sample_allowances_details/presentation/widgets/sample_details_page_app_widgets.dart';
import 'package:sample_allowances/src/routes/routes.dart';
import 'package:sample_allowances/src/ui/app_ui/widgets/app_bars/cn_common_app_bar.dart';
import 'package:sample_allowances/src/ui/themes/themes.dart';
import 'package:sample_allowances/src/ui/typography/typography.dart';
import 'package:sample_allowances/src/utils/utils.dart';

class SampleDetailsPageApp extends StatelessWidget {
  const SampleDetailsPageApp({
    required this.requestId,
    required this.isFromApproval,
    super.key,
  });

  final String? requestId;
  final bool isFromApproval;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.white,
      resizeToAvoidBottomInset: false,
      appBar: CnCommonAppBar(
        title: context.loc.sample_details_page_app_request_details,
        backgroundColor: ColorPalette.primaryColor,
      ),
      body: ColoredBox(
        color: ColorPalette.primaryColor,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: ColorPalette.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 24,
            ).copyWith(bottom: 0),
            child: Consumer(
              builder: (context, ref, child) {
                final sampleDetailsDataState = ref.watch(
                  sampleAllowancesDetailsViewModelProvider(
                    requestId,
                  ).select(
                    (s) => s.sampleDetailsData,
                  ),
                );

                return sampleDetailsDataState.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  initial: () =>
                      const Center(child: CircularProgressIndicator()),
                  noInternet: () => NoInternetHandler(
                    onRetry: () {
                      ref.invalidate(
                        sampleAllowancesDetailsViewModelProvider,
                      );
                    },
                  ),
                  error: (msg) => EmptyHandler(
                    onRetry: () {
                      ref.invalidate(
                        sampleAllowancesDetailsViewModelProvider,
                      );
                    },
                  ),
                  success: (data) {
                    final details = data;
                    final dependentList = data.dependents;
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          SampleDetailsRequestInfoApp(details),
                          _gap(),
                          SampleDetailsCurrentStatusApp(details),
                          _gap(),
                          if (dependentList != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: Column(
                                spacing: 16,
                                children: List.generate(
                                  dependentList.length,
                                  (index) {
                                    final dependent = dependentList[index];
                                    return SampleDetailsDependentsExpansionTileApp(
                                      header: Text(
                                        context.loc
                                            .sample_request_item_app_depend_information(
                                              index + 1,
                                            ),
                                        style: context.zTypo.medium16.copyWith(
                                          fontWeight: FontWeight.w500,
                                        ),
                                        textAlign: TextAlign.start,
                                      ),
                                      expandedContent: SampleDetailsInfoApp(
                                        item: RequestDetailsItemModel(
                                          dependentsName: dependent.name,
                                          academicYear: dependent.academicYear,
                                          universityName: dependent.universityName,
                                          classNo: dependent.classNo,
                                          semesters: dependent.semesters,
                                          invoiceNo: dependent.invoiceNo,
                                          invoiceAmount:
                                              dependent.invoiceAmount,
                                          deserveAmount:
                                              dependent.deservedAmount,
                                          paidAmountReserved:
                                              dependent.paidAmountReserved,
                                          attachments: dependent.attachments,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
      bottomNavigationBar: SampleDetailsBottomBarApp(
        isFromPending: isFromApproval,
        requestId: requestId ?? '',
      ),
    );
  }

  SizedBox _gap() => const SizedBox(height: 16);
}
