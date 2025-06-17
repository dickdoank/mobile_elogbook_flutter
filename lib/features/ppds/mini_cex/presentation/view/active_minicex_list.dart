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

class ActiveMinicexList extends StatefulWidget {
  final int status;
  const ActiveMinicexList({super.key, required this.status});

  @override
  State<ActiveMinicexList> createState() => _ActiveMinicexListBody();
}

class _ActiveMinicexListBody extends State<ActiveMinicexList> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.status == 0
                ? 'Active Mini CEX'
                : widget.status == 1
                ? 'Completed Mini CEX'
                : 'Rejected Mini CEX',
          ),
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
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: CardDetailTwoButton(
                leftTexts: [
                  '01 -01-2025 09:30',
                  'Exam Attempt Number 1',
                  'dr.Sanjaya Sp.U. (K)',
                ],
                button1Icon:
                    widget.status == 0
                        ? Icons.timer
                        : widget.status == 1
                        ? Icons.check_circle
                        : Icons.close,
                button1Color: Colors.deepOrange.shade300,
                showButton2: false,
                onButton1Tap: () {
                  // Handle button tap
                  nav.toFiledMiniCex();
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
