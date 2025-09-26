import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_list_view.dart';

import 'package:urolog/features/konsulen/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/tab_graphic_konsulen.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/app/router/config/route_extention.dart';

class HomeScreenKonsulen extends StatefulWidget {
  const HomeScreenKonsulen({super.key});

  @override
  State<StatefulWidget> createState() => _HomeScreenKonsulenState();
}

class _HomeScreenKonsulenState extends State<HomeScreenKonsulen> {
  int selectedTab = 0;
  String currentPeriod = 'week'; // sinkron dengan UI

  String getChartKeyFromTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return 'procedureLogChart';
      case 1:
        return 'researchChart';
      default:
        return 'procedureLogChart';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = HomeScreenKonsulenViewModel();
        // Fetch dashboard data ketika screen dibuat
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          final initialChart = getChartKeyFromTab(selectedTab);
          await viewModel.fetchGrafikashboardKonsulen(
            currentPeriod,
            initialChart,
          );
          await viewModel.fetchDashboardCardsKonsulen();
        });
        return viewModel;
      },
      child: const _HomeScreenKonsulenBody(),
    );
    // TODO: implement build
    throw UnimplementedError();
  }
}

/*class DetailScreen extends StatelessWidget {
  final String itemText;
  const DetailScreen({super.key, required this.itemText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail')),
      body: Center(child: Text('Tapped item: $itemText')),
    );
  }
}*/

class _HomeScreenKonsulenBody extends StatelessWidget {
  const _HomeScreenKonsulenBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenKonsulenViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Row(
                children: [
                  SizedBox(width: 10.w),
                  Image.asset(
                    Assets.images.urologLogo.path,
                    height: 20.h,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              CardHeader(
                profileImage: Icons.home,
                name: vm.name,
                position: vm.majorName,
                semester: vm.semester,
                university: vm.university,
                notificationIconData: Icons.notifications,
                onNotificationTap: () {
                  nav.toNotificationKonsulen();
                },
              ),
              // NotificationCard(
              //   icon: Icons.campaign_rounded,
              //   message: '3 new achievements!',
              // ),
              SizedBox(height: 16.h),
              TitleText(text: "Dashboard", fontWeight: FontWeight.bold),
              SizedBox(height: 10.h),
              TabScreenKonsulen(
                selectedTab: vm.selectedTab,
                onTabChanged: vm.setSelectedTab,
              ),
              SizedBox(height: 16.h),
              HorizontalSlidingCardListKonsulen(
                icons:
                    vm.iconPathsKonsulen
                        .map(
                          (path) => CardIconKonsulen.asset(path, isSvg: true),
                        )
                        .toList(),
                numbers: vm.numbers,
                texts: vm.texts,
                setupIds: vm.setupIdsFromGroupKonsulen,
                onItemTap: (index, setupId) {
                  debugPrint('Tap card $index, setupId=$setupId');
                  nav.toDashboardDetailCardKonsulen(setupId: setupId);
                },
              ),
              SizedBox(height: 16.h),
              CardListSectionKonsulen(
                items: vm.cardListItems,
                iconBuilder: (index) {
                  switch (index) {
                    case 0:
                      return Assets.icons.newEpaIcon;
                    case 1:
                      return Assets.icons.newResearchIcon;
                    case 2:
                      return Assets.icons.newRepositoryIcon;
                    case 3:
                      return Assets.icons.newMinicexIcon;
                    default:
                      return Assets.icons.newEpaIcon;
                  }
                },
                iconColorBuilder: (index) {
                  switch (index) {
                    case 0:
                      return AppColors.mainBlueSecondColor;
                    case 1:
                      return AppColors.mainGreenSecondColor;
                    case 2:
                      return AppColors.mainYellowSecondColor;
                    case 3:
                      return AppColors.mainPurpleSecondColor;
                    default:
                      return AppColors.mainBlueSecondColor;
                  }
                },
                iconGradientColorBuilder: (index) {
                  switch (index) {
                    case 0:
                      return AppColors.mainBlueThirdColor;
                    case 1:
                      return AppColors.mainGreenThirdColor;
                    case 2:
                      return AppColors.mainYellowThirdColor;
                    case 3:
                      return AppColors.mainPurpleThirdColor;
                    default:
                      return AppColors.mainBlueThirdColor;
                  }
                },
                cardColorBuilder: (index) {
                  switch (index) {
                    case 0:
                      return AppColors.mainBlueColor;
                    case 1:
                      return AppColors.mainGreenColor;
                    case 2:
                      return AppColors.mainYellowColor;
                    case 3:
                      return AppColors.mainPurpleColor;
                    default:
                      return AppColors.mainBlueColor;
                  }
                },
                onItemTap: (index, text) {
                  if (index == 0) {
                    nav.toEpaKonsulen();
                  } else if (index == 1) {
                    nav.toResearchListKonsulen();
                  } else if (index == 2) {
                    nav.toRepositoryKonsulen();
                  } else if (index == 3) {
                    nav.toMiniCexKonsulen();
                  }
                  // nav.toEpaProcedureLog();
                  // Add your dynamic logic here (navigation, state update, etc.)
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
