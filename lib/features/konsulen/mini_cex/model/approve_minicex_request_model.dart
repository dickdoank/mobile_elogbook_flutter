// mini_cex_submit_request.dart
import 'dart:io';
import 'package:dio/dio.dart';

class PenilaianItem {
  final String penilaianId; // <- String
  final String nilaiId; // <- String

  PenilaianItem({required this.penilaianId, required this.nilaiId});
}

class FinalEvaluationItem {
  final String penilaianId; // <- String
  final String nilaiId; // <- String

  FinalEvaluationItem({required this.penilaianId, required this.nilaiId});
}

class ApproveMinicexRequestModel {
  final String ujianId; // <- String
  final List<PenilaianItem> penilaian; // <- String IDs di dalam
  final List<FinalEvaluationItem> finalEvaluation; // <- String IDs di dalam
  final String observationDuration; // <- String
  final String feedbackDuration; // <- String
  final String satisfyingExam; // <- String

  /// feedback bisa berupa teks
  final String? feedbackText;

  /// atau berupa file audio
  final File? feedbackFile;

  ApproveMinicexRequestModel({
    required this.ujianId,
    required this.penilaian,
    required this.finalEvaluation,
    required this.observationDuration,
    required this.feedbackDuration,
    required this.satisfyingExam,
    this.feedbackText,
    this.feedbackFile,
  });

  Future<FormData> toFormData() async {
    final Map<String, dynamic> fields = {
      'ujian_id': ujianId,
      'observation_duration': observationDuration,
      'feedback_duration': feedbackDuration,
      'satisfying_exam': satisfyingExam,
    };

    // penilaian[]
    for (int i = 0; i < penilaian.length; i++) {
      fields['penilaian[$i][penilaian_id]'] = penilaian[i].penilaianId;
      fields['penilaian[$i][nilai_id]'] = penilaian[i].nilaiId;
    }

    // final_evaluation[]
    for (int i = 0; i < finalEvaluation.length; i++) {
      fields['final_evaluation[$i][penilaian_id]'] =
          finalEvaluation[i].penilaianId;
      fields['final_evaluation[$i][nilai_id]'] = finalEvaluation[i].nilaiId;
    }

    // feedback: text atau file
    if (feedbackFile != null) {
      fields['feedback'] = await MultipartFile.fromFile(
        feedbackFile!.path,
        filename: feedbackFile!.path.split('/').last,
      );
    } else if (feedbackText != null) {
      fields['feedback'] = feedbackText;
    }

    return FormData.fromMap(fields);
  }
}
