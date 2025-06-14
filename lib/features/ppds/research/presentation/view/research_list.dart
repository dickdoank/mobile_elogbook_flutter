import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_list_view.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/horizontal_sliding_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/notification_card.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/tab_graphic.dart';
import 'package:urolog/features/ppds/research/widget/card_list_research.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/research/presentation/view_model/research_view_model.dart';

class ResearchList extends StatelessWidget {
  const ResearchList({super.key});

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
      child: const _ResearchListBody(),
    );
  }
}

class _ResearchListBody extends StatelessWidget {
  const _ResearchListBody();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Research List'),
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
        body: ChangeNotifierProvider(
          create: (_) => ResearchViewModel(),
          child: Builder(
            builder:
                (context) => Container(
                  color: Colors.white,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 0.h,
                    ),
                    child: FutureBuilder<List<Datum>>(
                      future:
                          Provider.of<ResearchViewModel>(
                            context,
                            listen: false,
                          ).loadResearchList(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text('Error: ${snapshot.error}'),
                          );
                        } else if (!snapshot.hasData ||
                            snapshot.data!.isEmpty) {
                          return const Center(
                            child: Text('No research data available'),
                          );
                        }
                        final items = snapshot.data!;
                        return SingleChildScrollView(
                          child: Column(
                            children: [
                              CardListResearch(
                                items: items,
                                cardColorBuilder: (index) {
                                  if (index % 3 == 0) {
                                    return Color(0xFFFFF1C7);
                                  } else if (index % 3 == 1) {
                                    return Color(0xFFBCDDFF);
                                  } else {
                                    return Color(0xFFE3E5E7);
                                  }
                                },
                                onItemTap: (index, item) {
                                  log(
                                    'Tapped on research: "${item.nama}" at index $index',
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
