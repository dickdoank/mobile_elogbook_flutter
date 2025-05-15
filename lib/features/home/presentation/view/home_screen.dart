import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/auth/presentation/profile/profile_screen.dart';
import 'package:urolog/features/home/presentation/view/home_screen.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/common_widgets/card_header.dart';
import 'package:urolog/shared/common_widgets/notification_card.dart';
import 'package:urolog/shared/common_widgets/tab_graphic.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/ui_helpers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String name = appData.read(kKeyName);
  final String roleName = appData.read(kKeyRoleName);
  final String semester = appData.read(kKeySemesterName) ?? '';
  final String university = appData.read(kKeyUniversityName) ?? '';
  final String majorName = appData.read(kKeyMajorName) ?? '';
  final List<String> cardTexts = [
    'Left Card',
    'Center Card',
    'Right Card',
    'Card 4',
    'Card 5',
  ];

  final List<String> cardListItems = [
    'Card List Item 1',
    'Card List Item 2',
    'Card List Item 3',
    // Add more to test scroll: 'Card List Item 4', ...
  ];

  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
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
                name: name,
                position: majorName,
                semester: semester,
                university: university,
                notificationIcon: Icons.notifications,
              ),
              NotificationCard(
                icon: Icons.campaign_rounded,
                message: '3 new achievements!',
              ),
              TitleText(text: "Dashboard", fontWeight: FontWeight.bold),
              SizedBox(height: 5.h),
              TabScreen(
                selectedTab: selectedTab,
                onTabChanged: (index) => setState(() => selectedTab = index),
              ),
              TwoSideBySideCards(
                leftCardText: 'Left Card',
                rightCardText: 'Right Card',
              ),
              SizedBox(height: 16.h),
              HorizontalSlidingCardList(cardTexts: cardTexts),
              SizedBox(height: 16.h),
              CardListSection(items: cardListItems),
            ],
          ),
        ),
      ),
    );
  }
}



class TwoSideBySideCards extends StatelessWidget {
  final String leftCardText;
  final String rightCardText;

  const TwoSideBySideCards({
    required this.leftCardText,
    required this.rightCardText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Card(
            color: const Color(0xFFFFF8E1),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  leftCardText,
                  style: const TextStyle(color: Color(0xFF084287)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Card(
            color: const Color(0xFFE1FFF8),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  rightCardText,
                  style: const TextStyle(color: Color(0xFF084287)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class HorizontalSlidingCardList extends StatelessWidget {
  final List<String> cardTexts;

  const HorizontalSlidingCardList({required this.cardTexts});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cardTexts.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (_, index) {
          return SlidingCard(text: cardTexts[index]);
        },
      ),
    );
  }
}

class SlidingCard extends StatelessWidget {
  final String text;

  const SlidingCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF1F8E9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: SizedBox(
        width: 140,
        height: 80,
        child: Center(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16, color: Color(0xFF084287)),
          ),
        ),
      ),
    );
  }
}

class CardListSection extends StatelessWidget {
  final List<String> items;
  final void Function(int index, String text)? onItemTap;

  const CardListSection({required this.items, this.onItemTap, super.key});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Center(
          child: Text(
            "No items available",
            style: TextStyle(fontSize: 16.sp, color: Colors.grey),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      // Prevent nested scrolling, let parent scroll
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 6.h),
      itemBuilder: (context, idx) {
        final text = items[idx];
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(10.r),
            onTap: () => onItemTap?.call(idx, text),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              elevation: 1,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 18.w),
                child: Row(
                  children: [
                    const Icon(
                      Icons.menu,
                      size: 22,
                      color: Color(0xFF084287),
                      semanticLabel: 'Menu icon',
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      text,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: const Color(0xFF084287),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
