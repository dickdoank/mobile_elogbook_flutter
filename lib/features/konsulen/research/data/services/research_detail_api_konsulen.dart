import 'package:dio/dio.dart';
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

  Future<ResearchDetailResponseKonsulen> fetchResearchDetail({
    required ResearchDetailRequestKonsulen request,
  }) async {
    try {
      Response response = await postHttp(
        Endpoints.researchDetailKonsulen(),
        request.toJson(),
      );

      if (response.statusCode == 200) {
        return ResearchDetailResponseKonsulen.fromJson(response.data['data']);
      } else {
        throw Exception("Failed to fetch research detail");
      }
    } catch (e) {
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

      Response response = await postHttp(
        Endpoints.researchApproveKonsulen(),
        payload,
      );

      if (response.statusCode == 200) {
        return ApproveResearchResponse.fromJson(response.data);
      } else {
        throw Exception("Failed to approve research");
      }
    } catch (e) {
      rethrow;
    }
  }
}
