import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_list_view.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/notification_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/tab_graphic.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_detail.dart';
import 'package:urolog/shared/widgets/card_header.dart';

class EpaActiveAssessment extends StatelessWidget {
  const EpaActiveAssessment({super.key});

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
      child: const _EpaActiveAssessmentBody(),
    );
  }
}

class _EpaActiveAssessmentBody extends StatelessWidget {
  const _EpaActiveAssessmentBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Active Assessment'),
          leading: IconButton(
            icon: SvgPicture.asset(Assets.icons.backNavigator),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        backgroundColor: Colors.white,
        body: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CardDetail(
                        leftTexts: ['Date :', 'Time :', 'Procedure :'],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
