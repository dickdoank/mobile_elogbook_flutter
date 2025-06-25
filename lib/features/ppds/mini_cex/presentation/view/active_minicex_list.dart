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
import 'package:urolog/features/ppds/mini_cex/presentation/view_model/mini_cex_list_view_model.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/common_widgets/title_text.dart';
import 'package:urolog/shared/widgets/card_detail.dart';
import 'package:urolog/shared/widgets/card_detail_two_button.dart';
import 'package:urolog/shared/widgets/card_header.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

class ActiveMinicexList extends StatefulWidget {
  final int status;
  const ActiveMinicexList({super.key, required this.status});

  @override
  State<ActiveMinicexList> createState() => _ActiveMinicexListBody();
}

class _ActiveMinicexListBody extends State<ActiveMinicexList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title:
            widget.status == 0
                ? 'Active Mini CEX'
                : widget.status == 1
                ? 'Completed Mini CEX'
                : 'Rejected Mini CEX',
        onBackPressed: () {
          // Custom back action or fallback to Navigator.pop()
          Navigator.of(context).pop();
        },
      ),
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: CardListViewDetail(
                leftTexts: [
                  '01 -01-2025 09:30',
                  'EXAM ATTEMPT Number 1',
                  'dr.Sanjaya Sp.U. (K)',
                ],
                onItemTap: (index, text) {
                  widget.status == 0
                      ? nav.toFiledMiniCex(0)
                      : widget.status == 1
                      ? nav.toFiledMiniCex(1)
                      : widget.status == 2
                      ? nav.toFiledMiniCex(2)
                      : nav.toFiledMiniCex(0);
                },
                status:
                    widget.status == 0
                        ? 'active'
                        : widget.status == 1
                        ? 'completed'
                        : widget.status == 2
                        ? 'rejected'
                        : 'active',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
