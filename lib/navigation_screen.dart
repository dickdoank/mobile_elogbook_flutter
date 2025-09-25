import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/app/constants/text_font_style.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/view/ethical_violation_screen.dart';
import 'package:urolog/features/konsulen/home/presentation/view/home_screen_konsulen.dart';
import 'package:urolog/features/ppds/home/presentation/view/home_screen.dart';
import 'package:urolog/features/ppds/epa_assessment/presentation/view/epa_assessment_screen.dart';
import 'package:urolog/features/ppds/mini_cex/presentation/view/mini_cex_screen.dart';
import 'package:urolog/features/ppds/research/presentation/view/research_screen.dart';
import 'package:urolog/features/settings/presentation/view/setting_screen.dart';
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
    super.key,
    required this.icons,
    required this.selectedIndex,
    required this.onTabSelected,
    this.indicatorSize = 70,
    this.iconSize = 16,
    this.rowHeight = 74,
    this.horizontalPadding = 32,
  });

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
    final perIconWidth =
        (MediaQuery.of(context).size.width - widget.horizontalPadding * 2) /
        iconCount;
    final centerXs = List<double>.generate(
      iconCount,
      (i) => widget.horizontalPadding + perIconWidth * (i + 0.5),
    );
    final double unselectedYOffset = -12;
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(color: const Color(0xFFFFE490)),
                ),
              ),
            ),
          ),

          // Lingkaran putih indikator bergerak secara horizontal
          AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            left:
                centerXs[widget.selectedIndex] - widget.indicatorSize / 2 - 10,
            // ellipse wider than circle
            bottom: 8,
            // a little lower for ellipse fitting
            child: Container(
              width: widget.indicatorSize + 20, // ellipse: wider than circle
              height: widget.indicatorSize + 10, // ellipse: a bit taller
              decoration: BoxDecoration(
                color: const Color(0xFFFFE490),
                border: Border.all(width: 4, color: const Color(0xFFFFE490)),
                borderRadius: BorderRadius.all(
                  Radius.elliptical(
                    (widget.indicatorSize + 20) / 2,
                    (widget.indicatorSize + 10) / 2,
                  ),
                ),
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
            final double selectedIconScale =
                0.64; // Sesuaikan supaya icon pas proporsinya
            final double iconSizeNow =
                isSelected
                    ? widget.indicatorSize *
                        selectedIconScale // icon mengikuti bulatan
                    : widget.iconSize;
            final double iconLeft =
                isSelected
                    ? centerXs[widget.selectedIndex] - iconSizeNow / 2
                    : centerXs[index] - iconSizeNow / 2;
            final double iconBottom =
                isSelected
                    ? 15 + (widget.indicatorSize - iconSizeNow) / 2
                    : 0 +
                        (widget.rowHeight / 2) +
                        (isSelected ? selectedYOffset : unselectedYOffset);

            return AnimatedPositioned(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              left: iconLeft,
              bottom: iconBottom,
              child: GestureDetector(
                onTap: () => widget.onTabSelected(index),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  height: iconSizeNow,
                  width: iconSizeNow,
                  child: SvgPicture.asset(
                    widget.icons[index].iconAsset,
                    height: iconSizeNow,
                    width: iconSizeNow,
                    color:
                        isSelected
                            ? widget.icons[index].selectedColor
                            : widget.icons[index].unselectedColor,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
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

  late bool _showEpaAssessment = false;
  late bool _showMiniCex = false;
  late bool _showResearch = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  void didUpdateWidget(covariant NavigationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialIndex != oldWidget.initialIndex) {
      setState(() {
        _currentIndex = widget.initialIndex;
      });
    }
  }

  Widget get _getAddTabScreen {
    if (appData.read(kKeyRoleName) == "PPDS") {
      if (_showEpaAssessment) {
        return const EpaAssessmentScreen();
      } else if (_showMiniCex) {
        return const MiniCexScreen();
      } else if (_showResearch) {
        return const ResearchScreen();
      } else {
        return const HomeScreen();
      }
    } else {
      return const EthicalViolationScreen();
    }
  }

  Widget get _homeScreenByRole {
    if (appData.read(kKeyRoleName) == "PPDS") {
      return const HomeScreen();
    } else {
      return const HomeScreenKonsulen();
    }
  }

  List<Widget> get _screens => [
    _homeScreenByRole,
    _getAddTabScreen,
    const SettingScreen(),
  ];

  final List<Map<String, String>> _navItems = [
    {"label": "Home", "icon": Assets.icons.navigationHome},
    {"label": "Add", "icon": Assets.icons.navigationCreate},
    {"label": "Account", "icon": Assets.icons.navigationSettings},
  ];

  @override
  Widget build(BuildContext context) {
    final bool isAddTabSubScreenActive =
        _showEpaAssessment || _showMiniCex || _showResearch;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async => showExitConfirmationDialogDik(context),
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
        bottomNavigationBar:
            isAddTabSubScreenActive
                ? null
                : _buildBottomNavigationBar(), // <<== Conditionally hidden
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    // Build icons for the custom animated nav bar
    final List<NavBarIconData> iconData =
        _navItems.map((item) {
          return NavBarIconData(
            iconAsset: item['icon']!,
            selectedColor: AppColors.primaryColor,
            unselectedColor: AppColors.primaryColor,
          );
        }).toList();

    return BottomNavBarWithSlidingIndicator(
      icons: iconData,
      selectedIndex: _currentIndex,
      onTabSelected: _onItemTap,
      indicatorSize: 60,
      iconSize: 30,
      rowHeight: 64,
      horizontalPadding: 32,
    );
  }

  void _onItemTap(int index) {
    final label = _navItems[index]['label'];
    if (_currentIndex != index && _showEpaAssessment && index != 1) {
      setState(() {
        _showEpaAssessment = false;
      });
    }

    if (_currentIndex != index && _showResearch && index != 1) {
      setState(() {
        _showResearch = false;
      });
    }

    if (_currentIndex != index && _showMiniCex && index != 1) {
      setState(() {
        _showMiniCex = false;
      });
    }
    // if (label == "Account" && appData.read(kKeyIsLoggedIn) != true) {
    //   nav.toLogin();
    //   return;
    // }
    // Show popup when 'Add' tab is tapped
    if (label == "Add") {
      setState(() => _currentIndex = index);
      if (appData.read(kKeyRoleName) == "PPDS") {
        _showAddPopup();
      } else {
        _homeScreenByRole;
      }

      return; // Do not change the selected tab
    }
    setState(() => _currentIndex = index);
  }

  void _showAddPopup() async {
    await showDialog(
      context: context,
      barrierDismissible: false, // <-- Prevent dismiss on outside tap
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 10.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 48,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Center(
                        child: Text(
                          'Select',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            setState(() {
                              _showEpaAssessment = false;
                              _showResearch = false;
                              _showMiniCex = false;
                              _currentIndex = 0; // Stay on Add tab
                            });
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                  color: AppColors.mainBlueColor,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      Navigator.of(context).pop();
                      setState(() {
                        _currentIndex = 0;
                        nav.toEPA();
                      });
                    },
                    child: Stack(
                      children: [
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Opacity(
                            opacity: 0.20,
                            child: SvgPicture.asset(
                              Assets.icons.epaAssessmentIcon,
                              height: 60,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Center(
                            child: Text(
                              'EPA Assessment',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                  color: AppColors.mainGreenColor,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      Navigator.of(context).pop();
                      setState(() {
                        _currentIndex = 0;
                        nav.toResearch();
                      });
                    },
                    child: Stack(
                      children: [
                        Positioned(
                          right: 0,
                          top: 8,
                          child: Opacity(
                            opacity: 0.60,
                            child: SvgPicture.asset(
                              Assets.icons.coloredResearchIcon,
                              height: 40,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Center(
                            child: Text(
                              'Research',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                  color: AppColors.mainPurpleColor,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      Navigator.of(context).pop();
                      setState(() {
                        _currentIndex = 0;
                        nav.toMiniEx();
                      });
                    },
                    child: Stack(
                      children: [
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Opacity(
                            opacity: 0.60,
                            child: SvgPicture.asset(
                              Assets.icons.coloredMiniCexIcon,
                              height: 40,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Center(
                            child: Text(
                              'Mini CEX',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    // Do NOT set _currentIndex = 0 here, so the Add tab stays selected
  }
}

final Gradient defaultBgGradient = LinearGradient(
  colors: [
    AppColors.mainBlueColor,
    AppColors.mainBlueSecondColor.withValues(alpha: 0.7),
  ],
  begin: Alignment.bottomLeft,
  end: Alignment.topRight,
);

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
