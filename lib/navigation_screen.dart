
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/app/constants/text_font_style.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/auth/presentation/home/view/home_screen.dart';
import 'package:urolog/features/auth/presentation/login/view/login_screen.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/helper_methods.dart';
import 'package:urolog/utils/ui_helpers.dart';

// NavBarIconData remains unchanged
class NavBarIconData {
  final String iconAsset;
  final Color selectedColor;
  final Color unselectedColor;

  const NavBarIconData({
    required this.iconAsset,
    required this.selectedColor,
    required this.unselectedColor,
  });
}

// BottomNavBarWithSlidingIndicator converted to StatefulWidget for offer banner control
class BottomNavBarWithSlidingIndicator extends StatefulWidget {
  final List<NavBarIconData> icons;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final double indicatorSize;
  final double iconSize;
  final double rowHeight;
  final double horizontalPadding;

  const BottomNavBarWithSlidingIndicator({
    Key? key,
    required this.icons,
    required this.selectedIndex,
    required this.onTabSelected,
    this.indicatorSize = 70,
    this.iconSize = 16,
    this.rowHeight = 74,
    this.horizontalPadding = 32,
  }) : super(key: key);

  @override
  State<BottomNavBarWithSlidingIndicator> createState() =>
      _BottomNavBarWithSlidingIndicatorState();
}

class _BottomNavBarWithSlidingIndicatorState
    extends State<BottomNavBarWithSlidingIndicator> {
  bool isOfferVisible = true;

  @override
  Widget build(BuildContext context) {
    final iconCount = widget.icons.length;
    final perIconWidth = (MediaQuery.of(context).size.width - widget.horizontalPadding * 2) / iconCount;
    final centerXs = List<double>.generate(
      iconCount,
          (i) => widget.horizontalPadding + perIconWidth * (i + 0.5),
    );
    final double unselectedYOffset = -15;
    final double selectedYOffset = -30;

    return Container(
      color: Colors.white,
      height: widget.rowHeight + 16,
      alignment: Alignment.bottomCenter,

        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Animated offer banner - tetap (tidak diubah)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOut,
              left: 0,
              right: 0,
              bottom: 0,
              height: 65,
              child: Center(
                child: GestureDetector(
                  onTap: () => setState(() => isOfferVisible = false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE490),
                    ),
                  ),
                ),
              ),
            ),
            // Lingkaran putih indikator bergerak secara horizontal

            AnimatedPositioned(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              left: centerXs[widget.selectedIndex] - widget.indicatorSize / 2 - 10, // ellipse wider than circle
              bottom: 8, // a little lower for ellipse fitting
              child: Container(
                width: widget.indicatorSize + 20, // ellipse: wider than circle
                height: widget.indicatorSize + 10, // ellipse: a bit taller
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE490),
                  border: Border.all(
                    width: 4,
                    color: const Color(0xFFFFE490),
                  ),
                  borderRadius: BorderRadius.all(Radius.elliptical(
                    (widget.indicatorSize + 20) / 2,
                    (widget.indicatorSize + 10) / 2,
                  )),
                ),
                child: Center(
                  child: Container(
                    width: widget.indicatorSize,
                    height: widget.indicatorSize,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),


            ...List.generate(iconCount, (index) {
              final isSelected = widget.selectedIndex == index;
              final double selectedIconScale = 0.64; // Sesuaikan supaya icon pas proporsinya
              final double iconSizeNow = isSelected
                  ? widget.indicatorSize * selectedIconScale // icon mengikuti bulatan
                  : widget.iconSize;
              final double iconLeft = isSelected
                  ? centerXs[widget.selectedIndex] - iconSizeNow / 2
                  : centerXs[index] - iconSizeNow / 2;
              final double iconBottom = isSelected
                  ? 15 + (widget.indicatorSize - iconSizeNow) / 2
                  : 0 + (widget.rowHeight / 2) + (isSelected ? selectedYOffset : unselectedYOffset);

              return AnimatedPositioned(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                left: iconLeft,
                bottom: iconBottom,
                child: GestureDetector(
                  onTap: () => widget.onTabSelected(index),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    height: iconSizeNow,
                    width: iconSizeNow,
                    child: SvgPicture.asset(
                      widget.icons[index].iconAsset,
                      height: iconSizeNow,
                      width: iconSizeNow,
                      color: isSelected
                          ? widget.icons[index].selectedColor
                          : widget.icons[index].unselectedColor,
                    ),
                  ),
                ),
              );
            }),

          ],
        )

    );
  }
}

// Main navigation screen implementation
final class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  final List<Widget> _screens = const [
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
  ];

  final List<Map<String, String>> _navItems = [
    {"label": "Home", "icon": Assets.icons.home},
    {"label": "Category", "icon": Assets.icons.category},
    {"label": "Account", "icon": Assets.icons.account},
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async => showMaterialDialog(context),
      child: Scaffold(
        key: _scaffoldKey,
        body: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.50, 0.89),
              end: Alignment(0.50, 0.00),
              colors: [AppColors.cFFFFFF, AppColors.cFCFCFC],
            ),
          ),
          child: _screens[_currentIndex],
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    // Build icons for the custom animated nav bar
    final List<NavBarIconData> iconData = _navItems.map((item) {
      return NavBarIconData(
        iconAsset: item['icon']!,
        selectedColor: AppColors.primaryColor,
        unselectedColor: AppColors.c737373,
      );
    }).toList();

    return BottomNavBarWithSlidingIndicator(
      icons: iconData,
      selectedIndex: _currentIndex,
      onTabSelected: _onItemTap,
      indicatorSize: 70,
      iconSize: 28,
      rowHeight: 74,
      horizontalPadding: 12,
    );
  }

  void _onItemTap(int index) {
    final label = _navItems[index]['label'];
    if (label == "Account" && appData.read(kKeyIsLoggedIn) != true) {
      nav.toLogin();
      return;
    }
    setState(() => _currentIndex = index);
  }
}

// unchanged:
class UserGenaralPage extends StatelessWidget {
  const UserGenaralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "No User Logged In!",
            style: TextFontStyle.headline12w600c0C89BFstyleLexend,
          ),
          UIHelper.verticalSpaceMedium,
          GestureDetector(
            onTap: () => nav.toLogin(),
            child: Container(
              padding: EdgeInsets.all(14.sp),
              width: 150.w,
              decoration: BoxDecoration(color: AppColors.primaryColor),
              child: Center(
                child: Text(
                  "Login",
                  style: TextFontStyle.headline12w600c0C89BFstyleLexend
                      .copyWith(color: AppColors.cFEFFFE),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
