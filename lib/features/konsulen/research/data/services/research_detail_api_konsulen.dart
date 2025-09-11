import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; // untuk kDebugMode & debugPrint
import 'package:urolog/features/konsulen/research/presentation/model/approve_research_response.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_detail_request_konsulen.dart';
import 'package:urolog/features/konsulen/research/response/research_detail_response_konsulen.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';

final class ResearchDetailApiKonsulen {
  ResearchDetailApiKonsulen._internal();
  static final ResearchDetailApiKonsulen _singleton =
      ResearchDetailApiKonsulen._internal();
  static ResearchDetailApiKonsulen get instance => _singleton;

  /// Fetch research detail
  Future<ResearchDetailResponseKonsulen> fetchResearchDetail({
    required ResearchDetailRequestKonsulen request,
  }) async {
    try {
      Response response = await postHttp(
        Endpoints.researchDetailKonsulen(),
        request.toJson(),
      );

      if (kDebugMode) {
        debugPrint("📡 FetchResearchDetail Request: ${request.toJson()}");
        debugPrint(
          "📡 FetchResearchDetail Response Code: ${response.statusCode}",
        );
        debugPrint("📡 FetchResearchDetail Response Data: ${response.data}");
      }

      if (response.statusCode == 200) {
        return ResearchDetailResponseKonsulen.fromJson(response.data['data']);
      } else {
        throw Exception("Failed to fetch research detail");
      }
    } catch (e) {
      if (kDebugMode) debugPrint("❌ FetchResearchDetail Error: $e");
      rethrow;
    }
  }

  /// Approve research step
  Future<ApproveResearchResponse> approveResearch({
    required int historyId,
    required int stepStatusId,
    required String tanggalWaktu,
    required String desc,
  }) async {
    try {
      final payload = {
        "history_id": historyId,
        "step_status_id": stepStatusId,
        "tanggal_waktu": tanggalWaktu,
        "desc": desc,
      };

      if (kDebugMode) {
        debugPrint("➡️ ApproveResearch Request Payload: $payload");
      }

      // Gunakan PUT request
      Response response = await putHttp(
        Endpoints.researchApproveKonsulen(),
        payload,
      );

      if (kDebugMode) {
        debugPrint("⬅️ ApproveResearch Response Code: ${response.statusCode}");
        debugPrint("⬅️ ApproveResearch Response Data: ${response.data}");
      }

      if (response.statusCode == 200) {
        return ApproveResearchResponse.fromJson(response.data);
      } else {
        throw Exception(
          "Failed to approve research. Code: ${response.statusCode}",
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint("❌ ApproveResearch Error: $e");
      rethrow;
    }
  }
}
