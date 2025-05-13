
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/navigation_screen.dart';
import 'package:urolog/utils/ui_helpers.dart';

class MiniCexScreen extends StatefulWidget {
  const MiniCexScreen({super.key});

  @override
  State<MiniCexScreen> createState() => _MiniCexScreenState();
}

class _MiniCexScreenState extends State<MiniCexScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini CEX 3'),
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
