
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/features/auth/presentation/profile/profile_screen.dart';
import 'package:urolog/utils/ui_helpers.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
              SizedBox(height: 16.h),
              CardHeader(
                profileImage: Icons.home,
                name: 'John Doe',
                position: 'Software Engineer',
                notificationIcon: Icons.notifications,
              ),
              SizedBox(height: 16.h),
              NotificationCard(icon: Icons.campaign_rounded, message: '3 new achievements!'),
              SizedBox(height: 16.h),
              TabScreen(
                selectedTab: selectedTab,
                onTabChanged: (index) => setState(() => selectedTab = index),
              ),
              SizedBox(height: 16.h),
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

class CardHeader extends StatelessWidget {
  final IconData profileImage;
  final String name;
  final String position;
  final IconData notificationIcon;

  const CardHeader({
    required this.profileImage,
    required this.name,
    required this.position,
    required this.notificationIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
              customBorder: const CircleBorder(),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: Colors.grey[300],
                child: Icon(profileImage, size: 28, color: Colors.white),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(
                          fontSize: 18, color: Color(0xFF084287))),
                  const SizedBox(height: 4),
                  Text(position,
                      style: const TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
            Icon(notificationIcon, size: 28, color: const Color(0xFF084287)),
          ],
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final IconData icon;
  final String message;

  const NotificationCard({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      color: const Color(0xFFF7FCFF),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
        child: Row(
          children: [
            Icon(icon, size: 28, color: const Color(0xFF084287)),
            const SizedBox(width: 16),
            Text(message, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class TabScreen extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  const TabScreen({
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = ['Graphic', 'Details', 'Settings'];

    return Column(
      children: [
        Card(
          elevation: 3,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(14))),
          color: const Color(0xFFF1F8E9),
          child: DefaultTabController(
            length: tabs.length,
            initialIndex: selectedTab,
            child: TabBar(
              onTap: onTabChanged,
              labelColor: const Color(0xFF084287),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFF084287),
              tabs: tabs.map((t) => Tab(text: t)).toList(),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Builder(
          builder: (context) {
            switch (selectedTab) {
              case 0:
                return const GraphicBarSection();
              case 1:
                return const DetailsTabContent();
              case 2:
                return const SettingsTabContent();
              default:
                return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}

class GraphicBarSection extends StatelessWidget {
  const GraphicBarSection();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFE3F2FD),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      elevation: 3,
      child: SizedBox(
        height: 200,
        child: Center(
          child: Text('Graphic Bar (replace with chart)',
              style: TextStyle(color: Color(0xFF084287))),
        ),
      ),
    );
  }
}

class DetailsTabContent extends StatelessWidget {
  const DetailsTabContent();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF1F8E9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      elevation: 3,
      child: const SizedBox(
        height: 200,
        child: Center(
          child: Text('Details Section',
              style: TextStyle(color: Color(0xFF33691E))),
        ),
      ),
    );
  }
}

class SettingsTabContent extends StatelessWidget {
  const SettingsTabContent();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF3E0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      elevation: 3,
      child: const SizedBox(
        height: 200,
        child: Center(
          child: Text('Settings Section',
              style: TextStyle(color: Color(0xFFEF6C00))),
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
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(leftCardText,
                    style: const TextStyle(color: Color(0xFF084287))),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Card(
            color: const Color(0xFFE1FFF8),
            elevation: 2,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(rightCardText,
                    style: const TextStyle(color: Color(0xFF084287))),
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
          child: Text(text,
              style: const TextStyle(fontSize: 16, color: Color(0xFF084287))),
        ),
      ),
    );
  }
}


class CardListSection extends StatelessWidget {
  final List<String> items;
  final void Function(int index, String text)? onItemTap;

  const CardListSection({
    required this.items,
    this.onItemTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Center(
          child: Text(
            "No items available",
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Prevent nested scrolling, let parent scroll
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
