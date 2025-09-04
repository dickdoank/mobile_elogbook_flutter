import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/database/model/repository_ppds/resident_ppds_request_model.dart';
import 'package:urolog/features/ppds/repository/data/services/resident_ppds_api.dart';
import 'package:urolog/features/ppds/repository/model/resident_model_response.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

class RepositoryViewModel extends ChangeNotifier {
  final _api = ResidentPpdsApi.instance;

  bool _loading = false;
  String? _error;
  List<ResidentPpdsModelResponseData> _items = [];

  String _keyword = '';

  bool get isLoading => _loading;
  String? get error => _error;
  List<ResidentPpdsModelResponseData> get residents => _items;

  Future<void> loadInitial() async {
    _keyword = '';
    await _loadResidentPpds();
  }

  void onSearchChanged(String keyword) {
    _keyword = keyword;
    _loadResidentPpds();
  }

  Future<void> refresh() => _loadResidentPpds();

  String _sanitizeKeyword(String s) => s.replaceAll('|', ' ').trim();

  Future<String?> _readHospitalId() async {
    // 1) coba pakai constant (='rumah_sakit_id')
    final v1 = await appData.read(kKeyRumahSakitID);
    if (v1 != null && v1.toString().trim().isNotEmpty) {
      return v1.toString().trim();
    }
    // 2) coba key literal yang sekarang dipakai saat login
    final v2 = await appData.read('kKeyRumahSakitID');
    if (v2 != null && v2.toString().trim().isNotEmpty) {
      return v2.toString().trim();
    }
    // 3) coba di Hive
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

  Future<void> _loadResidentPpds() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final rsIdStr = await _readHospitalId();
      // fallback aman (biar sama seperti Postman) jika belum ada
      final rsId = (rsIdStr == null || rsIdStr.isEmpty) ? '2' : rsIdStr;

      final kw = _sanitizeKeyword(_keyword);
      // kalau LIKE di BE butuh wildcard, pakai %$kw%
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

      // debug log
      debugPrint(
        '[ResidentRepo] rsId="$rsId", keyword="$_keyword", keyValue="$keyValue"',
      );
      debugPrint('[ResidentRepo] payload: ${req.toJson()}');

      final resp = await _api.call(req);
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
