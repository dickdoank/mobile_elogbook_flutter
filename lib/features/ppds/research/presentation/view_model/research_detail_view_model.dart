import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/database/model/research/research_detail_request_model.dart';
import 'package:urolog/features/ppds/research/data/services/research_detail_api.dart';
import 'package:urolog/features/ppds/research/model/research_detail_response_model.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

import '../../../../../database/model/research/research_update_request_model.dart'
    show ResearchUpdateHistoryRequestModel;
import '../../data/services/research_update_history_api.dart';
import '../../model/research_update_response_model.dart';

class ResearchDetailViewModel extends ChangeNotifier {
  final _api = ResearchDetailApi.instance;
  final _updateApi = ResearchUpdateHistoryApi.instance;

  bool _loading = false;
  String? _error;
  ResearchDetailResponseModel _detail = ResearchDetailResponseModel.empty();

  bool get isLoading => _loading;
  String? get error => _error;
  ResearchDetailResponseModel get detail => _detail;
  bool _updating = false;
  String? _updateError;

  bool get isUpdating => _updating;
  String? get updateError => _updateError;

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

  /// Return: `ResearchUpdateHistoryResponseModel?`
  Future<ResearchUpdateHistoryResponseModel?> updateHistory({
    required int historyId,
    required int stepStatusId,
    required DateTime tanggalWaktu,
    String? desc,
    File? file,
    String? slugToRefresh,
  }) async {
    _updating = true;
    _updateError = null;
    notifyListeners();

    try {
      final req = ResearchUpdateHistoryRequestModel(
        historyId: historyId,
        stepStatusId: stepStatusId,
        tanggalWaktu: tanggalWaktu,
        desc: desc,
        file: file,
      );

      final resp = await _updateApi.call(req);

      if (resp.status == 200 || resp.status == 201) {
        ToastUtil.showShortToast('Research history updated ✔');

        // opsional: refresh detail agar timeline langsung update
        if (slugToRefresh != null && slugToRefresh.isNotEmpty) {
          await initDetail(slugToRefresh);
        }
      } else {
        ToastUtil.showShortToast(resp.statusMessage);
      }

      return resp;
    } catch (e) {
      _updateError = e.toString();
      ToastUtil.showShortToast('Update research history failed ❌');
      return null;
    } finally {
      _updating = false;
      notifyListeners();
    }
  }
}
