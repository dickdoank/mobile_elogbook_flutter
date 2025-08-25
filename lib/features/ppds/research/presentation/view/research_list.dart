import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/features/ppds/research/widget/card_list_research.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/ppds/research/presentation/view_model/research_view_model.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

class ResearchList extends StatefulWidget {
  const ResearchList({super.key});

  @override
  State<ResearchList> createState() => _ResearchListState();
}

class _ResearchListState extends State<ResearchList> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) =>
              ResearchViewModel()..loadResearchList(), // ✅ panggil API di sini
      child: const _ResearchListBody(),
    );
  }
}

class _ResearchListBody extends StatelessWidget {
  const _ResearchListBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ResearchViewModel>();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Research List',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
        child: Builder(
          builder: (_) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.error != null) {
              return Center(child: Text('Error: ${vm.error}'));
            }
            if (vm.items.isEmpty) {
              return const Center(child: Text('No research data available'));
            }

            // vm.items tipe-nya List<Datum> dari ResearchListResponseModel
            final items = vm.items;

            return SingleChildScrollView(
              child: Column(
                children: [
                  CardListResearch(
                    items: items, // <-- pastikan tipe yang diminta widget cocok
                    cardColorBuilder: (index) {
                      if (index % 3 == 0) {
                        return const Color(0xFFFFF1C7);
                      } else if (index % 3 == 1) {
                        return const Color(0xFFBCDDFF);
                      } else {
                        return const Color(0xFFE3E5E7);
                      }
                    },
                    onItemTap: (index, item) {
                      nav.toResearchDetail(item.slug);
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
