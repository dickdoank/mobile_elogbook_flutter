
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/utils/ui_helpers.dart';

class EpaAssessmentScreen extends StatefulWidget {
  const EpaAssessmentScreen({super.key});

  @override
  State<EpaAssessmentScreen> createState() => _EpaAssessmentScreenState();
}

class _EpaAssessmentScreenState extends State<EpaAssessmentScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Procedure Log'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
            // NavigationScreen();
          },
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            // Your content here
          ),
        ),
      ),
    );
  }
}

