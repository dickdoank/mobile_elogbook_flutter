import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import '../../data/repositories/rating_epa_assesment_konsulen_rx.dart';
import '../../model/epa_detail_model.dart';
import '../../data/repositories/epa_detail_rx.dart';

// ⬇️ Tambahan import untuk level difficulty/entrustment
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';

class EpaDetailViewModel extends ChangeNotifier {
  final _subject = BehaviorSubject<List<MahasiswaDetail>>();

  bool _loading = false;
  String? _error;
  List<MahasiswaDetail> _resp = [];

  bool get isLoading => _loading;
  String? get error => _error;
  List<MahasiswaDetail> get response => _resp;

  late final EpaDetailRx _rx = EpaDetailRx(empty: [], dataFetcher: _subject);

  // -----------------------------
  // STATE untuk Levels (Difficulty & Entrustment)
  // -----------------------------
  final _levelSubject = BehaviorSubject<LevelOfComplexityResponse>();
  late final RatingEpaAssesmentKonsulenRx _levelRx =
      RatingEpaAssesmentKonsulenRx(
        empty: LevelOfComplexityResponse(
          status: 0,
          statusMessage: 'Empty',
          dataCount: 0,
          data: const [],
        ),
        dataFetcher: _levelSubject,
      );

  bool _loadingLevels = false;
  String? _errorLevels;
  LevelOfComplexityResponse _difficultyLevels = LevelOfComplexityResponse(
    status: 0,
    statusMessage: 'Empty',
    dataCount: 0,
    data: const [],
  );
  LevelOfComplexityResponse _entrustmentLevels = LevelOfComplexityResponse(
    status: 0,
    statusMessage: 'Empty',
    dataCount: 0,
    data: const [],
  );

  bool get isLoadingLevels => _loadingLevels;
  String? get errorLevels => _errorLevels;
  LevelOfComplexityResponse get difficultyLevels => _difficultyLevels;
  LevelOfComplexityResponse get entrustmentLevels => _entrustmentLevels;

  EpaDetailViewModel() {
    _rx.stream.listen(
      (r) {
        _resp = r;
        notifyListeners();
      },
      onError: (e) {
        _error = e.toString();
        notifyListeners();
      },
    );
  }

  // =============================
  // FETCH DETAIL (existing)
  // =============================
  Future<void> fetchDetail(int konsulenId, int statusId) async {
    _loading = true;
    _error = null;
    notifyListeners();

    final request = {
      "usePaginator": true,
      "getDataLengthPagitor": 10,
      "filterData": true,
      "key_name": "praktiks.konsulen.id|praktiks.logKegiatanPraktik.status_id",
      "key_operator": "=|=",
      "key_value": "$konsulenId|$statusId",
      "order_by": "created_at",
      "order_type": "desc",
      "showRelatedData": true,
      "showTimeStamp": false,
      "makeVisibleTimeStamp": "created_at",
      "additionalRelations": ["praktiks.logKegiatanPraktik"],
      "excludedRelations": [
        "status",
        "rumahSakit",
        "mahasiswa",
        "penilaian_etika",
        "konsulen",
        "praktiks.konsulen",
        "praktiks.logKegiatanPraktik.tindakan",
        "pelatihan",
      ],
      "flatten_keys": [
        "rumahSakit.nama",
        "mahasiswa.nama",
        "mahasiswa.universitas.nama",
        "praktiks.logKegiatanPraktik.tindakan.nama:nama_tindakan",
        "praktiks.logKegiatanPraktik.tindakan.deskripsi:desc_tindakan",
      ],
      "excludeColumn": [
        "konsulen_id",
        "mahasiswa_id",
        "pelatihan_id",
        "rumah_sakit_id",
        "tanggal_mulai",
        "tanggal_berakhir",
        "status_applikasi_id",
        "praktiks.mahasiswa_id",
        "praktiks.praktik_id",
        "praktiks.rumah_sakit_id",
        "praktiks.status_applikasi_id",
        "praktiks.pelatihan_mahasiswa_id",
        "praktiks.tanggal_waktu_mulai",
        "praktiks.tanggal_waktu_selesai",
        "praktiks.konsulen_id",
      ],
    };

    try {
      final r = await _rx.call(request: request);
      _resp = r;
    } catch (e) {
      _resp = [];
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  // =============================
  // FETCH LEVELS (NEW)
  // =============================

  /// Ambil *Level of Complexity* (type|groub = difficulty|clinical-skill)
  Future<void> fetchLevelsDifficulty() async {
    _loadingLevels = true;
    _errorLevels = null;
    notifyListeners();

    try {
      final resp = await _levelRx.callDifficulty();
      _difficultyLevels = resp;
    } catch (e) {
      _difficultyLevels = LevelOfComplexityResponse(
        status: 0,
        statusMessage: e.toString(),
        dataCount: 0,
        data: const [],
      );
      _errorLevels = e.toString();
    } finally {
      _loadingLevels = false;
      notifyListeners();
    }
  }

  /// Ambil *Entrustment Level* (type|groub = entrustment|entrustment-level)
  Future<void> fetchLevelsEntrustment() async {
    _loadingLevels = true;
    _errorLevels = null;
    notifyListeners();

    try {
      final resp = await _levelRx.callEntrustment();
      _entrustmentLevels = resp;
    } catch (e) {
      _entrustmentLevels = LevelOfComplexityResponse(
        status: 0,
        statusMessage: e.toString(),
        dataCount: 0,
        data: const [],
      );
      _errorLevels = e.toString();
    } finally {
      _loadingLevels = false;
      notifyListeners();
    }
  }

  /// Helper: ambil keduanya berurutan.
  Future<void> fetchAllLevels() async {
    _loadingLevels = true;
    _errorLevels = null;
    notifyListeners();

    try {
      final diff = await _levelRx.callDifficulty();
      final entr = await _levelRx.callEntrustment();
      _difficultyLevels = diff;
      _entrustmentLevels = entr;
    } catch (e) {
      _errorLevels = e.toString();
    } finally {
      _loadingLevels = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subject.close();
    _levelSubject.close();
    super.dispose();
  }
}
