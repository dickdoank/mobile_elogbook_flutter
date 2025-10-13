import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/localization/app_localization.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_list_view.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/tab_graphic.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/component/spacer_custom.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/logo_row.dart';

import '../../../../auth/presentation/profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;
  String currentPeriod = 'week';

  String getChartKeyFromTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return 'procedureLogChart';
      case 1:
        return 'researchChart';
      case 2:
        return 'examRequiredChart';
      default:
        return 'procedureLogChart';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = HomeScreenViewModel();
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          final initialChart = getChartKeyFromTab(selectedTab);
          await viewModel.fetchProcedureLogChartData(
            currentPeriod,
            initialChart,
          );
          await viewModel.fetchDashboardCards();
        });
        return viewModel;
      },
      child: const _HomeScreenBody(),
    );
  }
}

class _HomeScreenBody extends StatefulWidget {
  const _HomeScreenBody();

  @override
  State<_HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<_HomeScreenBody> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

    return Scaffold(
      backgroundColor: Color(0xFF98CBFF),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF98CBFF), // atas (biru muda)
                Colors.white, // bawah
              ],
              stops: [0.0, 0.9], // 90% gradasi, sisanya putih penuh
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ======= BAGIAN FIXED (TIDAK SCROLL) =======
                LogoRow(imagePath: Assets.images.medjourney.path),
                const SpacerCustom(),
                CardHeader(
                  profileImage: Icons.home,
                  name: vm.name,
                  position: vm.majorName,
                  semester: vm.semester,
                  university: vm.university,
                  onNotificationTap: nav.toNotification,
                  onProfileTap: () async {
                    final changed = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    );
                    if (changed == true && mounted) {
                      setState(() {});
                    }
                  },
                ),
                SpacerCustom(),

                // ======= BAGIAN SCROLL (DARI SINI KE BAWAH) =======
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.only(top: 0.h, bottom: 12.h),
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TitleText(
                                text: AppLocalization.of(
                                  context,
                                )!.translate("dashboard"),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SpacerCustom(),
                            TabScreen(
                              selectedTab: vm.selectedTab,
                              onTabChanged: vm.setSelectedTab,
                            ),
                            const SpacerCustom(),
                          ],
                        ),
                      ),
                      SpacerCustom(),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TitleText(
                                text: 'Overview',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            HorizontalSlidingCardList(
                              icons:
                                  vm.iconPaths
                                      .map(
                                        (p) => CardIcon.asset(p, isSvg: true),
                                      )
                                      .toList(),
                              numbers: vm.numbers,
                              texts: vm.texts,
                              setupIds: vm.setupIdsFromGroup,
                              onItemTap: (index, setupId) {
                                debugPrint('Tap card $index, setupId=$setupId');
                                nav.toDashboardDetailCard(setupId: setupId);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SpacerCustom(),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TitleText(
                                text: 'Menu',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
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
                                  nav.toEpaProcedureLog();
                                } else if (index == 1) {
                                  nav.toResearchList();
                                } else if (index == 2) {
                                  nav.toRepository();
                                } else if (index == 3) {
                                  nav.toMiniCexList();
                                }
                              },
                            ),
                          ],
                        ),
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
