
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/repository/view/teaching_staff_detail_screen.dart';

import '../model/model_view_detail_teaching.dart';

class TeachingStaffDetail extends StatelessWidget {
  const TeachingStaffDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ModelViewDetailTeaching(),
      child:  MyAppTeaching(),
    );
  }
}

class MyAppTeaching extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: TeachingStaffDetailScreen(),
    );
  }
}