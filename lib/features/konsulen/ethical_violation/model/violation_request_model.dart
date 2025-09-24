import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart' show MediaType;
import 'package:path/path.dart' as p;

class ViolationRequestModel {
  final String mahasiswaId;
  final String recordDate;
  final String notes;
  final File feedbackFile;

  ViolationRequestModel({
    required this.mahasiswaId,
    required this.recordDate,
    required this.notes,
    required this.feedbackFile,
  });

  Future<FormData> toFormData() async {
    // Tentukan MIME type dari ekstensi file
    final ext = p.extension(feedbackFile.path).toLowerCase();
    final mediaType =
        ext == '.wav'
            ? MediaType('audio', 'wav')
            : ext == '.mp3'
            ? MediaType('audio', 'mpeg')
            : MediaType('application', 'octet-stream');

    return FormData.fromMap({
      "mahasiswa_id": mahasiswaId,
      "record_date": recordDate,
      "notes": notes,
      "feedback": await MultipartFile.fromFile(
        feedbackFile.path,
        filename: feedbackFile.uri.pathSegments.last,
        contentType: mediaType, // pastikan MIME benar
      ),
    });
  }
}
