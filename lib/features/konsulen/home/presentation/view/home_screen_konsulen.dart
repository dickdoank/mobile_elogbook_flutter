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

class HomeScreenKonsulen extends StatelessWidget {
  const HomeScreenKonsulen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenKonsulenViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFF98CBFF),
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
              SizedBox(height: 16.h),

              /// Title Dashboard
              TitleText(text: "Dashboard", fontWeight: FontWeight.bold),
              SizedBox(height: 10.h),

              /// --- Container untuk TabScreenKonsulen ---
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      /// Tab (Procedure Log & Research)
                      TabScreenKonsulen(
                        selectedTab: vm.selectedTab,
                        onTabChanged: vm.setSelectedTab,
                      ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              /// --- Container untuk HorizontalSlidingCardListKonsulen ---
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Overview",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      HorizontalSlidingCardListKonsulen(
                        icons:
                            vm.iconPathsKonsulen
                                .map(
                                  (path) =>
                                      CardIconKonsulen.asset(path, isSvg: true),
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
                    ],
                  ),
                ),
              ),

              SizedBox(height: 16.h),

              /// --- Container untuk CardListSectionKonsulen ---
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: CardListSectionKonsulen(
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
                    },
                  ),
                ),
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
// import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
// import 'package:urolog/features/konsulen/home/presentation/widgets/card_list_view.dart';
// import 'package:urolog/features/konsulen/home/presentation/widgets/horizontal_sliding_card.dart';
// import 'package:urolog/features/konsulen/home/presentation/widgets/tab_graphic_konsulen.dart';
// import 'package:urolog/gen/assets.gen.dart';
// import 'package:urolog/gen/colors.gen.dart';
// import 'package:urolog/shared/common_widgets/title_text.dart';
// import 'package:urolog/shared/widgets/card_header.dart';
// import 'package:urolog/app/router/config/route_extention.dart';

// class HomeScreenKonsulen extends StatelessWidget {
//   const HomeScreenKonsulen();

//   @override
//   Widget build(BuildContext context) {
//     final vm = context.watch<HomeScreenKonsulenViewModel>();

//     return Scaffold(
//       backgroundColor: const Color(0xFF98CBFF),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 10.h),
//               Row(
//                 children: [
//                   SizedBox(width: 10.w),
//                   Image.asset(
//                     Assets.images.urologLogo.path,
//                     height: 20.h,
//                     fit: BoxFit.contain,
//                   ),
//                 ],
//               ),
//               SizedBox(height: 10.h),
//               CardHeader(
//                 profileImage: Icons.home,
//                 name: vm.name,
//                 position: vm.majorName,
//                 semester: vm.semester,
//                 university: vm.university,
//                 notificationIconData: Icons.notifications,
//                 onNotificationTap: () {
//                   nav.toNotificationKonsulen();
//                 },
//               ),
//               SizedBox(height: 16.h),
//               TitleText(text: "Dashboard", fontWeight: FontWeight.bold),
//               SizedBox(height: 10.h),

//               /// --- Container untuk TabScreenKonsulen ---
//               Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(16.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       /// Tab (Procedure Log & Research)
//                       TabScreenKonsulen(
//                         selectedTab: vm.selectedTab,
//                         onTabChanged: vm.setSelectedTab,
//                       ),
//                       SizedBox(height: 16.h),
//                     ],
//                   ),
//                 ),
//               ),

//               SizedBox(height: 16.h),

//               /// --- Container untuk HorizontalSlidingCardListKonsulen ---
//               Container(
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(16.w),
//                   child: HorizontalSlidingCardListKonsulen(
//                     icons:
//                         vm.iconPathsKonsulen
//                             .map(
//                               (path) =>
//                                   CardIconKonsulen.asset(path, isSvg: true),
//                             )
//                             .toList(),
//                     numbers: vm.numbers,
//                     texts: vm.texts,
//                     setupIds: vm.setupIdsFromGroupKonsulen,
//                     onItemTap: (index, setupId) {
//                       debugPrint('Tap card $index, setupId=$setupId');
//                       nav.toDashboardDetailCardKonsulen(setupId: setupId);
//                     },
//                   ),
//                 ),
//               ),

//               SizedBox(height: 16.h),

//               /// --- Card List Section (EPA, Research, Repository, MiniCex) ---
              
              


//               CardListSectionKonsulen(
//                 items: vm.cardListItems,
//                 iconBuilder: (index) {
//                   switch (index) {
//                     case 0:
//                       return Assets.icons.newEpaIcon;
//                     case 1:
//                       return Assets.icons.newResearchIcon;
//                     case 2:
//                       return Assets.icons.newRepositoryIcon;
//                     case 3:
//                       return Assets.icons.newMinicexIcon;
//                     default:
//                       return Assets.icons.newEpaIcon;
//                   }
//                 },
//                 iconColorBuilder: (index) {
//                   switch (index) {
//                     case 0:
//                       return AppColors.mainBlueSecondColor;
//                     case 1:
//                       return AppColors.mainGreenSecondColor;
//                     case 2:
//                       return AppColors.mainYellowSecondColor;
//                     case 3:
//                       return AppColors.mainPurpleSecondColor;
//                     default:
//                       return AppColors.mainBlueSecondColor;
//                   }
//                 },
//                 iconGradientColorBuilder: (index) {
//                   switch (index) {
//                     case 0:
//                       return AppColors.mainBlueThirdColor;
//                     case 1:
//                       return AppColors.mainGreenThirdColor;
//                     case 2:
//                       return AppColors.mainYellowThirdColor;
//                     case 3:
//                       return AppColors.mainPurpleThirdColor;
//                     default:
//                       return AppColors.mainBlueThirdColor;
//                   }
//                 },
//                 cardColorBuilder: (index) {
//                   switch (index) {
//                     case 0:
//                       return AppColors.mainBlueColor;
//                     case 1:
//                       return AppColors.mainGreenColor;
//                     case 2:
//                       return AppColors.mainYellowColor;
//                     case 3:
//                       return AppColors.mainPurpleColor;
//                     default:
//                       return AppColors.mainBlueColor;
//                   }
//                 },
//                 onItemTap: (index, text) {
//                   if (index == 0) {
//                     nav.toEpaKonsulen();
//                   } else if (index == 1) {
//                     nav.toResearchListKonsulen();
//                   } else if (index == 2) {
//                     nav.toRepositoryKonsulen();
//                   } else if (index == 3) {
//                     nav.toMiniCexKonsulen();
//                   }
//                 },
//               ),
//               SizedBox(height: 20.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
