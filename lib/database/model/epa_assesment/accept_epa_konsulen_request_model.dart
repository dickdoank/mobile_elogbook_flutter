// lib/features/konsulen/penilaian/data/models/create_penilaian_log_request.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as p;

class AcceptEpaKonsulenRequestModel {
  final int logPraktikId;
  final List<int> ratingIds;

  /// File audio/voice note (opsional). Kirim null kalau tidak ada.
  final File? deskripsiFile;

  const AcceptEpaKonsulenRequestModel({
    required this.logPraktikId,
    required this.ratingIds,
    this.deskripsiFile,
  });

  Future<FormData> toFormData() async {
    final form = FormData();

    // field biasa
    form.fields.add(MapEntry('log_praktik_id', logPraktikId.toString()));

    // array rating -> kirim sebagai key berulang: rating_id[]
    for (final id in ratingIds) {
      form.fields.add(MapEntry('rating_id[]', id.toString()));
    }

    // file (opsional)
    if (deskripsiFile != null) {
      final file = deskripsiFile!;
      final filename = p.basename(file.path);
      final mime = lookupMimeType(file.path) ?? 'application/octet-stream';
      final type = mime.split('/'); // [primary, sub]
      form.files.add(
        MapEntry(
          'deskripsi',
          await MultipartFile.fromFile(
            file.path,
            filename: filename,
            contentType: MediaType(type.first, type.last),
          ),
        ),
      );
    }

    return form;
  }
}
