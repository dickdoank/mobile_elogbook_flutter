import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_list_view.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/notification_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/tab_graphic.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_detail.dart';
import 'package:urolog/shared/widgets/card_detail_two_button.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

class ExpiredAssessment extends StatelessWidget {
  const ExpiredAssessment({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = HomeScreenViewModel();
        // Fetch dashboard data when screen is created
        WidgetsBinding.instance.addPostFrameCallback((_) {
          viewModel.fetchDashboardData();
        });
        return viewModel;
      },
      child: const _ExpiredAssessmentBody(),
    );
  }
}

class _ExpiredAssessmentBody extends StatelessWidget {
  const _ExpiredAssessmentBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Expired Assessment',
          onBackPressed: () {
            // Custom back action or fallback to Navigator.pop()
            Navigator.of(context).pop();
          },
        ),
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: CardListViewDetail(
              leftTexts: [
                '01 -01-2025 09:30',
                'Operasi TURP',
                'dr.Sanjaya Sp.U. (K)',
              ],
              status: 'expired',
              onItemTap: (index, text) {
                nav.toApproveEpaAssessment();
              },
            ),
          ),
        ),
      ),
    );
  }
}
