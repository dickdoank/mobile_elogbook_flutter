import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_list_view.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/notification_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/tab_graphic.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_detail.dart';
import 'package:urolog/shared/widgets/card_detail_two_button.dart';
import 'package:urolog/shared/widgets/card_header.dart';

class CompletedAssessment extends StatelessWidget {
  const CompletedAssessment({super.key});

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
      child: const _CompletedAssessmentBody(),
    );
  }
}

class _CompletedAssessmentBody extends StatefulWidget {
  const _CompletedAssessmentBody();

  @override
  State<_CompletedAssessmentBody> createState() =>
      _EpaActiveAssessmentBodyState();
}

class _EpaActiveAssessmentBodyState extends State<_CompletedAssessmentBody> {
  int _selectedTab = 0;
  final List<String> _tabs = ['Completed', 'Rejected'];

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Completed Assessment'),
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
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 2,
                    horizontal: 2,
                  ),
                  child: Row(
                    children:
                        _tabs.map((tab) {
                          final isSelected = _tabs[_selectedTab] == tab;
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 1.0,
                              ),
                              child: ChoiceChip(
                                label: Text(tab),
                                selected: isSelected,
                                onSelected: (_) {
                                  setState(() {
                                    _selectedTab = _tabs.indexOf(tab);
                                  });
                                },
                                selectedColor: Colors.white,
                                backgroundColor: Colors.grey[200],
                                labelStyle: TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                ),
                SizedBox(height: 16.h),
                if (_selectedTab == 0)
                  Padding(
                    padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CardDetailTwoButton(
                          leftTexts: [
                            '01 -01-2025 09:30',
                            'Operasi TURP',
                            'dr.Sanjaya Sp.U. (K)',
                          ],
                          button1Icon: Icons.check_circle,
                          showButton2: false,
                          onButton1Tap: () {
                            // Handle button tap
                            nav.toApproveEpaAssessment();
                          },
                        ),
                        CardDetailTwoButton(
                          leftTexts: [
                            '01 -01-2025 09:30',
                            'Operasi TURP',
                            'dr.Sanjaya Sp.U. (K)',
                          ],
                          button1Icon: Icons.check_circle,
                          showButton2: false,
                          onButton1Tap: () {
                            // Handle button tap
                            nav.toApproveEpaAssessment();
                          },
                        ),
                        CardDetailTwoButton(
                          leftTexts: [
                            '01 -01-2025 09:30',
                            'Operasi TURP',
                            'dr.Sanjaya Sp.U. (K)',
                          ],
                          button1Icon: Icons.check_circle,
                          showButton2: false,
                          onButton1Tap: () {
                            // Handle button tap
                            nav.toApproveEpaAssessment();
                          },
                        ),
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.only(top: 4.h, bottom: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CardDetailTwoButton(
                          leftTexts: [
                            '01 -01-2025 09:30',
                            'Operasi TURP',
                            'dr.Sanjaya Sp.U. (K)',
                          ],
                          button1Icon: Icons.close_rounded,
                          button1Color: Colors.red,
                          showButton2: false,
                          onButton1Tap: () {
                            // Handle button tap
                            nav.toApproveEpaAssessment();
                          },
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
