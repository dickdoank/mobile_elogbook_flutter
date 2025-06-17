import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_list_accordion_view.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_list_view.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/notification_card.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/tab_graphic.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/tab_graphic_konsulen.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/app/router/config/route_extention.dart';

class HomeScreenKonsulen extends StatelessWidget {
  const HomeScreenKonsulen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeScreenKonsulenViewModel(),
      child: const _HomeScreenKonsulenBody(),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String itemText;
  const DetailScreen({Key? key, required this.itemText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail')),
      body: Center(child: Text('Tapped item: ' + itemText)),
    );
  }
}

class _HomeScreenKonsulenBody extends StatelessWidget {
  const _HomeScreenKonsulenBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenKonsulenViewModel>();

    return SafeArea(
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 10.w),
                  Image.asset(
                    Assets.images.urologLogo.path,
                    height: 20.h,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
              SizedBox(height: 5.h),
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
              TitleText(text: "Dashboard", fontWeight: FontWeight.bold),
              SizedBox(height: 5.h),
              TabScreenKonsulen(
                selectedTab: vm.selectedTab,
                onTabChanged: vm.setSelectedTab,
              ),
              SizedBox(height: 16.h),
              HorizontalSlidingCardList(
                icons:
                    vm.iconPathsKonsulen
                        .map((path) => CardIcon.asset(path, isSvg: true))
                        .toList(),
                numbers: vm.numbers,
                texts: vm.texts,
              ),
              SizedBox(height: 16.h),
              CardListSection(
                items: vm.cardListItems,
                onItemTap: (index, text) {
                  // nav.toEpaKonsulen();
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
            ],
          ),
        ),
      ),
    );
  }
}
