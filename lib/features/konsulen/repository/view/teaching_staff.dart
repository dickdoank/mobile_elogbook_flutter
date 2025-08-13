import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/repository/model/model_view_teaching_stafff.dart';
import 'package:urolog/features/konsulen/repository/view/teaching_staff_screen.dart';

class TeachingStaff extends StatelessWidget {
  const TeachingStaff({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ModelViewTeachingStafff(),
      child: const MyAppTeaching(),
    );
}
}

class MyAppTeaching extends StatelessWidget {
  const MyAppTeaching({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TeachingStaffScreen(),
    );
  }
}