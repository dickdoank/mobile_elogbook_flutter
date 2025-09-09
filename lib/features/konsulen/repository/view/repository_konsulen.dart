// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';

// import 'package:urolog/gen/assets.gen.dart';
// import 'package:urolog/app/router/config/route_extention.dart';

// class RepositoryKonsulen extends StatelessWidget {
//   const RepositoryKonsulen({super.key});

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
import 'package:urolog/shared/widgets/card_list_view_main.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

class RepositoryKonsulen extends StatelessWidget {
  const RepositoryKonsulen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final viewModel = HomeScreenKonsulenViewModel();
        // Fetch dashboard data when screen is created
        WidgetsBinding.instance.addPostFrameCallback((_) {
          viewModel.fetchGrafikashboardKonsulen('week', '');
        });
        return viewModel;
      },
      child: const _RepositoryBody(),
    );
  }
}

class _RepositoryBody extends StatelessWidget {
  const _RepositoryBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenKonsulenViewModel>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Repository',
        onBackPressed: () {
          // Custom back action or fallback to Navigator.pop()
          nav.toHome();
        },
      ),
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            children: [
              CardListViewMain(
                items: vm.repositoryListItems,
                cardColorBuilder: (index) {
                  // Example: alternate colors by index
                  if (index == 0) {
                    return Color(0xFFFFF1C7); // default color
                  } else if (index == 1) {
                    return Color(0xFFBCDDFF);
                  } else if (index == 2) {
                    return Color(0xFFE3E5E7);
                  } else {
                    return Color(0xFFE3E5E7); // fallback color
                  }
                },
                onItemTap: (index, text) {
                  if (index == 0) {
                    nav.toTeachingStaffPpds();
                  } else if (index == 1) {
                    nav.toResidentPpdsRepository();
                  } else if (index == 2) {
                    nav.toEpaAssesmentRepository();
                  }
                  // nav.toEpaActiveAssessment();
                  // Add your dynamic logic here (navigation, state update, etc.)
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
