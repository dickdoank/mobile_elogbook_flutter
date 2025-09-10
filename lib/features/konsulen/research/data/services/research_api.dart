import 'package:dio/dio.dart';
import 'package:urolog/features/konsulen/research/presentation/model/research_response_model.dart';
import 'package:urolog/shared/networks/dio/dio.dart';
import 'package:urolog/shared/networks/endpoints.dart';

final class ResearchApi {
  ResearchApi._internal();
  static final ResearchApi _singleton = ResearchApi._internal();
  static ResearchApi get instance => _singleton;

  /// Jika [completed] == true -> pakai endpoint research/konsulen-complete
  /// jika false -> pakai research/konsulen-active
  Future<ResearchResponseModel> fetchResearchList({
    required int konsulenId,
    required bool completed,
  }) async {
    try {
      final body = {
        "usePaginator": false,
        "getDataLengthPagitor": 10,
        "showRelatedData": true,
        "filterData": true,
        "key_name": "konsulen.id",
        "key_value": konsulenId.toString(),
        "key_operator": "=",
        "key_logic": "and",
        "order_by": "created_at",
        "order_type": "desc",
        "excludeColumn": ["mahasiswa_id", "konsulen_id"],
        "excludedRelations": ["mahasiswa", "konsulen"],
        "flatten_keys": [
          "mahasiswa.nama:agent_of_change_name",
          "konsulen.nama",
        ],
        "additionalRelations": [
          "history.status",
          "history.stateStatus",
          "history",
        ],
        "showLatestHistoryData": true,
        "showTimeStamp": true,
        "makeVisibleTimeStamp": "created_at",
      };

      final endpoint =
          completed
              ? Endpoints.researchKonsulenComplete()
              : Endpoints.researchKonsulenActive();

      Response response = await postHttp(endpoint, body);

      if (response.statusCode == 200) {
        return ResearchResponseModel.fromJson(response.data);
      } else {
        throw Exception("Failed to fetch research list");
      }
    } catch (e) {
      rethrow;
    }
  }
}
