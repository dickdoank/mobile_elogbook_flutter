import 'package:flutter/foundation.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/database/model/research/research_detail_request_model.dart';
import 'package:urolog/features/ppds/research/data/services/research_detail_api.dart';
import 'package:urolog/features/ppds/research/model/research_detail_response_model.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

class ResearchDetailViewModel extends ChangeNotifier {
  final _api = ResearchDetailApi.instance;

  bool _loading = false;
  String? _error;
  ResearchDetailResponseModel _detail = ResearchDetailResponseModel.empty();

  bool get isLoading => _loading;
  String? get error => _error;
  ResearchDetailResponseModel get detail => _detail;

  /// init untuk panggil detail by slug
  Future<void> initDetail(String slug) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final req = ResearchDetailRequestModel(
        researchSlug: slug,
        showRelatedData: true,
        isDeletable: false,
        excludedRelations: const [
          "mahasiswa",
          "konsulen",
          "history.statestatus",
          "history.status",
        ],
        flattenKeys: const [
          "mahasiswa.nama:agent_of_change_name",
          "konsulen.nama",
          "history.status.name:status_name",
          "history.statestatus.name:state",
        ],
        excludeColumn: const [
          "mahasiswa_id",
          "konsulen_id",
          "history.research_id",
          "history.status_id",
        ],
      );

      final resp = await _api.call(req);

      _detail = resp;
      ToastUtil.showShortToast('Load research detail success ✔');
    } catch (e) {
      _error = e.toString();
      _detail = ResearchDetailResponseModel.empty(_error);
      ToastUtil.showShortToast('Load research detail failed ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
