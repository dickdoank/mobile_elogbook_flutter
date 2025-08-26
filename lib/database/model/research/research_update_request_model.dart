// lib/database/model/research/update_research_history_request_model.dart

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

class ResearchUpdateHistoryRequestModel {
  final int historyId;
  final int stepStatusId;
  final DateTime tanggalWaktu;
  final String? desc;
  final File? file;

  ResearchUpdateHistoryRequestModel({
    required this.historyId,
    required this.stepStatusId,
    required this.tanggalWaktu,
    this.desc,
    this.file,
  });

  /// Format ke FormData sesuai API BE (POST + _method=PUT)
  Future<FormData> toFormData() async {
    final ts = DateFormat('yyyy-MM-dd HH:mm:ss').format(tanggalWaktu);

    final form = FormData();

    form.fields.add(MapEntry('history_id', historyId.toString()));
    form.fields.add(MapEntry('step_status_id', stepStatusId.toString()));
    form.fields.add(MapEntry('tanggal_waktu', ts));
    form.fields.add(MapEntry('desc', desc ?? ''));
    form.fields.add(const MapEntry('_method', 'PUT'));

    if (file != null) {
      form.files.add(
        MapEntry(
          'file_link',
          await MultipartFile.fromFile(
            file!.path,
            filename: p.basename(file!.path),
          ),
        ),
      );
    }

    return form;
  }
}
