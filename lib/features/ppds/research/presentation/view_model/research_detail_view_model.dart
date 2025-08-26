// lib/features/ppds/research/presentation/view_model/research_detail_view_model.dart

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/database/model/research/research_detail_request_model.dart';
import 'package:urolog/features/ppds/research/data/services/research_detail_api.dart';
import 'package:urolog/features/ppds/research/model/research_detail_response_model.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

import 'package:urolog/database/model/research/setup_index_request_model.dart';
import 'package:urolog/features/ppds/research/data/services/setup_index_api.dart';
import 'package:urolog/features/ppds/research/model/setup_index_response_model.dart';

import '../../../../../database/model/research/research_update_request_model.dart'
    show ResearchUpdateHistoryRequestModel;
import '../../data/services/research_update_history_api.dart';
import '../../model/research_update_response_model.dart';

class ResearchDetailViewModel extends ChangeNotifier {
  final _api = ResearchDetailApi.instance;
  final _updateApi = ResearchUpdateHistoryApi.instance;

  final _setupApi = SetupIndexApi.instance;

  bool _loading = false;
  String? _error;
  ResearchDetailResponseModel _detail = ResearchDetailResponseModel.empty();
  SetupIndexResponseModel _stepValueIndex = SetupIndexResponseModel.empty();

  bool get isLoading => _loading;
  String? get error => _error;
  ResearchDetailResponseModel get detail => _detail;
  SetupIndexResponseModel get stepValueInddex => _stepValueIndex;
  int? _defaultStepStatusId;
  int? get defaultStepStatusId => _defaultStepStatusId;

  bool _updating = false;
  String? _updateError;

  bool get isUpdating => _updating;
  String? get updateError => _updateError;

  // ---------------- DETAIL ----------------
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

  // ---------------- SETUP: ambil step_status_id default untuk PPDS ----------------

  Future<void> fetchDefaultStepStatusForPPDS() async {
    try {
      final req = SetupIndexRequestModel(
        filterData: true,
        keyName: "type|setup_name",
        keyOperator: "=|=",
        keyValue: "Research|id_state_status_default_create_research_done",
        justUnique: true,
        uniqueColumn: "setup_name",
        orderBy: "setup_value",
        orderType: "asc",
      );

      final res = await _setupApi.call(req);
      _stepValueIndex = res; // simpan objeknya juga

      // ambil setup_value -> int
      final list = res.data ?? const [];
      final raw = (list.isNotEmpty ? list.first.setupValue : null) ?? '12';
      _defaultStepStatusId = int.tryParse(raw) ?? 12;

      notifyListeners();
    } catch (_) {
      _defaultStepStatusId = 12; // fallback
      notifyListeners();
    }
  }

  // ---------------- UPDATE: generic (pakai stepStatusId yang dikirim) ----------------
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

  // ---------------- UPDATE: khusus PPDS (auto ambil step_status_id dari setup) ----------------
  Future<ResearchUpdateHistoryResponseModel?> updateHistoryForPPDS({
    required int historyId,
    required DateTime tanggalWaktu,
    String? desc,
    File? file,
    int? stepStatusId,
    String? slugToRefresh,
  }) async {
    return updateHistory(
      historyId: historyId,
      stepStatusId: stepStatusId ?? 0,
      tanggalWaktu: tanggalWaktu,
      desc: desc,
      file: file,
      slugToRefresh: slugToRefresh,
    );
  }
}
