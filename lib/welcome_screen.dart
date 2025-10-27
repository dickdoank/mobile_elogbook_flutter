import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_updater.dart';
import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';

final class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppUpdater.checkAndPrompt(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // background tetap
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxW = constraints.maxWidth * 0.55;
            final maxH = constraints.maxHeight * 0.22;

            return Container(
              width: double.infinity,
              height: double.infinity,
              color: AppColors.cFEFFFE,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40.h),
                  Padding(
                    padding: EdgeInsets.all(14.sp),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: maxW,
                        maxHeight: maxH,
                      ),
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: Image.asset(Assets.images.medjourneybiru.path),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
