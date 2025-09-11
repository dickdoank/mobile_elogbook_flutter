import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_response_model.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/teaching_staff/teaching_staff_detail_screen.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';

import '../../../model/model_view_detail_teaching.dart';

class TeachingStaffDetail extends StatelessWidget {
  final DataKonsulenResponseTeaching doctor; // data dari GoRoute extra

  const TeachingStaffDetail({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ModelViewDetailTeaching(),
      child: TeachingStaffDetailScreen(doctor: doctor),
    );
  }
}
