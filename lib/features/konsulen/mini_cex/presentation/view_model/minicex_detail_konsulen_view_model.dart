import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/mini_cex/data/services/mini_cex_detail_konsulen_api.dart';
import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/detail_mini_cex/minicex_detail_konsulen_response_model.dart';

Future<MiniCexDetailData?> _fetchDetailUjian(String slugID) async {
  try {
    final request = MiniCexDetailKonsulenRequestModel(
      slug: slugID,
      additionalRelations: [
        "levelOfComplexity.rate",
        "satisfying.rate",
        "pasien.type",
        "penilaian.nilai",
        "penilaian.itemPenilaian",
        "mahasiswa.universitas",
        "focus",
        "divisi",
      ],
      excludedRelations: [
        "mahasiswa",
        "level_of_complexity",
        "satisfying",
        "focus",
        "divisi",
        "pasien",
      ],
      flattenKeys: [
        "mahasiswa.nama:nama_mahasiswa",
        "mahasiswa.universitas.nama:mahasiswa_univ",
        "divisi.name:nama_divisi",
        "focus.name:nama_focus",
      ],
    );

    final resp = await MiniCexDetailKonsulenApi.instance.call(request);

    return resp?.data; // ✅ langsung object, bukan list
  } catch (e, st) {
    debugPrint("Error fetching detail: $e\n$st");
    rethrow;
  }
}
