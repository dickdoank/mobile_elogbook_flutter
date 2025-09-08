// lib/features/ppds/repository/presentation/view_model/resident_list_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

// Request & Model
import 'package:urolog/database/model/repository_ppds/resident_ppds_request_model.dart';
import 'package:urolog/features/ppds/repository/model/resident_model_response.dart';

// Rx wrapper (pola yang kamu kasih)
import '../../data/repositories/resident_ppds_rx.dart';

class RepositoryViewModel extends ChangeNotifier {
  // ==== Rx instance
  final ResidentPpdsRx _rx = ResidentPpdsRx(
    empty: ResidentPpdsResponseModel(),
    dataFetcher: BehaviorSubject<ResidentPpdsResponseModel>(),
  );

  // ==== state
  bool _loading = false;
  String? _error;
  String _keyword = '';
  List<ResidentPpdsModelResponseData> _items = [];

  // ==== getters
  bool get isLoading => _loading;
  String? get error => _error;
  List<ResidentPpdsModelResponseData> get residents => _items;

  // ==== public API
  Future<void> loadInitial() async {
    _keyword = '';
    await _load();
  }

  void onSearchChanged(String keyword) {
    _keyword = keyword;
    _load();
  }

  Future<void> refresh() => _load();

  // ==== helpers
  String _sanitizeKeyword(String s) => s.replaceAll('|', ' ').trim();

  Future<String?> _readHospitalId() async {
    // 1) kunci utama dari constants
    final v1 = await appData.read(kKeyRumahSakitID);
    if (v1 != null && v1.toString().trim().isNotEmpty) {
      return v1.toString().trim();
    }
    // 2) fallback kunci lama
    final v2 = await appData.read('kKeyRumahSakitID');
    if (v2 != null && v2.toString().trim().isNotEmpty) {
      return v2.toString().trim();
    }
    // 3) coba hive
    try {
      final hv1 = await hiveBox.get(kKeyRumahSakitID);
      if (hv1 != null && hv1.toString().trim().isNotEmpty) {
        return hv1.toString().trim();
      }
      final hv2 = await hiveBox.get('kKeyRumahSakitID');
      if (hv2 != null && hv2.toString().trim().isNotEmpty) {
        return hv2.toString().trim();
      }
    } catch (_) {}
    return null;
  }

  // ==== core loader (pakai Rx)
  Future<void> _load() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final rsIdStr = await _readHospitalId();
      // jika belum tersimpan, kosongkan agar BE handle sesuai kebutuhanmu
      final rsId = (rsIdStr == null || rsIdStr.isEmpty) ? '' : rsIdStr;

      final kw = _sanitizeKeyword(_keyword);
      final keyValue = kw.isEmpty ? '$rsId|' : '$rsId|$kw';

      final req = ResidentPpdsRequestModel(
        usePaginator: false,
        getDataLengthPagitor: 20,
        showRelatedData: false,
        additionalRelations: const [
          "praktiks.tindakan",
          "pelatihans.praktik",
          "pelatihans.praktik.logKegiatanPraktik",
          "pelatihans.praktik.logKegiatanPraktik.status",
        ],
        excludedRelations: const [
          "universitas",
          "user",
          "praktiks",
          "pelatihan_mahasiswa",
          "praktik_ratings",
          "tingkat_semester",
          "praktik_ratings",
        ],
        showTimeStamp: true,
        makeVisibleTimeStamp: "updated_at",
        filterData: true,
        keyName: "pelatihanMahasiswa.rumah_sakit_id|nama",
        keyOperator: "=|like",
        keyValue: keyValue,
        keyLogic: "and|and",
        orderBy: "tahun_angkatan",
        orderType: "desc",
      );

      // debug (optional)
      debugPrint(
        '[ResidentListVM] rsId="$rsId", keyword="$_keyword", keyValue="$keyValue"',
      );
      debugPrint('[ResidentListVM] payload: ${req.toJson()}');

      final resp = await _rx.call(request: req);
      _items = resp.data ?? <ResidentPpdsModelResponseData>[];
    } catch (e) {
      _error = e.toString();
      _items = [];
      ToastUtil.showShortToast('Load resident repository failed ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
