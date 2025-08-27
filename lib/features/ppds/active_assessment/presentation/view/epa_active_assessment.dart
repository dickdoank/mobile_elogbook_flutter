import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

class EpaActiveAssessment extends StatelessWidget {
  const EpaActiveAssessment({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = HomeScreenViewModel();
        // Fetch dashboard data when screen is created
        WidgetsBinding.instance.addPostFrameCallback((_) {
          viewModel.fetchProcedureLogChartData('week', '');
        });
        return viewModel;
      },
      child: const _EpaActiveAssessmentBody(),
    );
  }
}

class _EpaActiveAssessmentBody extends StatelessWidget {
  const _EpaActiveAssessmentBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Active Assessment',
        onBackPressed: () {
          // Custom back action or fallback to Navigator.pop()
          Navigator.of(context).pop();
        },
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: CardListViewDetail(
            leftTexts: [
              '01 -01-2025 09:30',
              'Operasi TURP',
              'dr.Sanjaya Sp.U. (K)',
            ],
            onItemTap: (index, text) {
              nav.toApproveEpaAssessment();
            },
          ),
        ),
      ),
    );
  }
}
