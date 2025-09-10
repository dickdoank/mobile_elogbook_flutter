// lib/database/model/epa_assesment/reject_epa_konsulen_request_model.dart

import 'dart:io';

import 'package:dio/dio.dart';

class RejectEpaKonsulenRequestModel {
  final int logPraktikId;
  final String? deskripsiText;
  final File? deskripsiFile;

  RejectEpaKonsulenRequestModel({
    required this.logPraktikId,
    this.deskripsiText,
    this.deskripsiFile,
  });

  Map<String, dynamic> toFormData() {
    final map = <String, dynamic>{'log_praktik_id': logPraktikId.toString()};

    if (deskripsiText != null && deskripsiText!.isNotEmpty) {
      map['deskripsi'] = deskripsiText!;
    }

    if (deskripsiFile != null) {
      map['deskripsi'] = MultipartFile.fromFileSync(
        deskripsiFile!.path,
        filename: deskripsiFile!.path.split('/').last,
      );
    }

    return map;
  }
}
