
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/app/constants/text_font_style.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/utils/di.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      image: Assets.images.onBoarding1.path,
      description: 'Clinical Activity Logbook App that Streamlines Learning and Evaluation for Students, Consultants, and Lecturers in Medical Education.',
    ),
    _OnboardingPageData(
      image: Assets.images.onBoarding2.path,
      description: 'Fill in your daily UROLOG by E-REA quickly and accurately, track your competency progress, and request real-time validation from consultants.',
    ),
    _OnboardingPageData(
      image: Assets.images.onBoarding3.path,
      description: 'Review, validate, or provide feedback on student-reported activities directly from the app.',
    ),
    _OnboardingPageData(
      image: Assets.images.onBoarding4.path,
      description: 'Start using  UROLOG by E-REA for a structured and efficient medical learning experience.',
    ),
  ];

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      _finishOnboarding();
    }
  }

  void _onSkip() {
    _finishOnboarding();
  }

  Future<void> _finishOnboarding() async {
    await appData.write(kKeyIsExploring, true);
    nav.toLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      children: [
                        SizedBox(height: 50),
                        Expanded(
                          child: Image.asset(
                            page.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 40),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                         style: TextFontStyle
                            .headline12w500c0C89BFstyleLexend
                            .copyWith(
                        color: AppColors.primaryColor,
                          fontSize: 18.sp,
                        ),
                        ),
                        SizedBox(height: 80),
                      ],
                    ),
                  );
                },
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _currentPage != _pages.length - 1
              ? TextButton(
            onPressed: _onSkip,
            child: Text("Skip"),
          )
              : SizedBox(width: 64), // reserve space for skip so "Done" doesn't shift
          Row(
            children: List.generate(_pages.length, (index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == _currentPage ? Colors.blueAccent : Colors.grey.shade400,
                ),
              );
            }),
          ),
          TextButton(
            onPressed: _onNext,
            child: Text(_currentPage == _pages.length - 1 ? 'Done' : 'Next'),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPageData {
  final String image;
  final String description;
  _OnboardingPageData({required this.image, required this.description});
}
