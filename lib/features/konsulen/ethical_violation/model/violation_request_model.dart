// lib/features/konsulen/ethical_violation/model/violation_request_model.dart
import 'dart:io';
import 'package:dio/dio.dart';

class ViolationRequestModel {
  final String mahasiswaId;
  final String recordDate; // format yyyy-MM-dd
  final String notes;
  final File feedbackFile;

  ViolationRequestModel({
    required this.mahasiswaId,
    required this.recordDate,
    required this.notes,
    required this.feedbackFile,
  });

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      "mahasiswa_id": mahasiswaId,
      "record_date": recordDate,
      "notes": notes,
      "feedback": await MultipartFile.fromFile(
        feedbackFile.path,
        filename: feedbackFile.uri.pathSegments.last,
      ),
    });
  }
}
