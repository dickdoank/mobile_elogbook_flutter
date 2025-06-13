import 'dart:developer';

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
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/app/router/config/route_extention.dart';

class EpaProcedureLog extends StatelessWidget {
  const EpaProcedureLog({super.key});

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
      child: const _EpaProcedureLogBody(),
    );
  }
}

class _EpaProcedureLogBody extends StatelessWidget {
  const _EpaProcedureLogBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Epa Procedure Log'),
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
                CardListSection(
                  items: vm.procedureLogListItems,
                  cardColorBuilder: (index) {
                    // Example: alternate colors by index
                    if (index == 0) {
                      return Color(0xFFFFF1C7); // default color
                    } else if (index == 1) {
                      return Color(0xFFBCDDFF);
                    } else if (index == 2) {
                      return Color(0xFFE3E5E7);
                    } else {
                      return Color(0xFFE3E5E7); // fallback color
                    }
                  },
                  onItemTap: (index, text) {
                    log('Tapped on $text at index $index');
                    if (index == 0) {
                      // Navigate to the Epa Active Assessment screen
                      nav.toEpaActiveAssessment();
                    } else if (index == 1) {
                      // Handle other taps if necessary
                      nav.toCompletedAssessment();
                    } else if (index == 2) {
                      nav.toExpiredAssessment();
                    }

                    // Add your dynamic logic here (navigation, state update, etc.)
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
