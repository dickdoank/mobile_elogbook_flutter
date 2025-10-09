// lib/features/ppds/practical_activities/presentation/view_model/practical_activities_log_vm.dart
import 'package:flutter/foundation.dart';
import 'package:urolog/utils/toast.dart';

// ===== APIs (master + create log + log praktikum) =====
import 'package:urolog/features/ppds/epa_assessment/data/services/procedure_api.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/procedure_group_action_api.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/level_of_complexity_api.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/supervisor_api.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/konsulen_api.dart';
import 'package:urolog/features/ppds/epa_assessment/data/services/create_procedure_log_api.dart';
import '../../../../../app/constants/app_constants.dart';
import '../../../../../utils/di.dart';
import '../../data/services/practical_activities_log_api.dart';

// ===== Requests =====
import 'package:urolog/database/model/procedure/procedures_request_model.dart';
import 'package:urolog/database/model/procedure/procedure_group_action_request_model.dart';
import 'package:urolog/database/model/procedure/level_of_complexity_request_model.dart';
import 'package:urolog/database/model/konsulen/supervisor_request_model.dart';
import 'package:urolog/database/model/konsulen/konsulen_reqyest_model.dart';
import 'package:urolog/database/model/procedure/create_procedure_log_request_model.dart';
import '../../../../../database/model/epa_assesment/practical_activities_log_request_model.dart';

// ===== Responses =====
import 'package:urolog/features/ppds/epa_assessment/model/procedure_response_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/procedure_group_action_response_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/level_of_complexity_response_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/konsulen_response_response_model.dart';
import 'package:urolog/features/ppds/epa_assessment/model/create_procedure_log_response_model.dart';
import '../../model/practical_activities_log_response_model.dart';
import '../../model/supervisor_response_model.dart';

class EpaAssesmentViewModel extends ChangeNotifier {
  // ===== state umum =====
  bool _loading = false; // loading untuk operasi besar (init / reset)
  bool _loadingMore = false; // loading untuk infinite scroll
  String? _error;

  bool get isLoading => _loading;
  bool get isLoadingMore => _loadingMore;
  String? get error => _error;

  // ===== data log praktikum =====
  PracticalActivitiesLogResponseModel _resp =
      PracticalActivitiesLogResponseModel.empty();
  List<PracticalActivitiesLogData> _items = [];
  int _page = 1;
  bool _hasMore = true;

  List<PracticalActivitiesLogData> get items => _items;
  int get currentPage => _page;
  bool get hasMore => _hasMore;
  PracticalActivitiesLogResponseModel get response => _resp;
  List<DataKonsulenResponse> get konsulenList =>
      _konsulens?.data ?? <DataKonsulenResponse>[];
  // cache request (untuk refresh / loadMore)
  late PracticalActivitiesLogRequestModel _baseReq;

  // ===== data master (form EPA) =====
  ProcedureResponseModel? _procedures;
  ProcedureGroupActionResponseModel? _groups;
  LevelOfComplexityResponse? _levelsDifficulty;
  LevelOfComplexityResponse? _levelsEntrustment;
  SupervisorResponseModel? _supervisors;
  KonsulenResponseModel? _konsulens;

  ProcedureResponseModel? get procedures => _procedures;
  ProcedureGroupActionResponseModel? get groups => _groups;
  LevelOfComplexityResponse? get levelsDifficulty => _levelsDifficulty;
  LevelOfComplexityResponse? get levelsEntrustment => _levelsEntrustment;
  SupervisorResponseModel? get supervisors => _supervisors;
  KonsulenResponseModel? get konsulens => _konsulens;

  // ===== API singletons =====
  final _procedureApi = ProcedureApi.instance;
  final _groupApi = ProcedureGroupActionApi.instance;
  final _levelApi = LevelOfComplexityApi.instance;
  final _supervisorApi = SupervisorApi.instance;
  final _konsulenApi = KonsulenApi.instance;
  final _createLogApi = CreateProcedureLogApi.instance;
  final _activitiesApi = PracticalActivitiesLogApi.instance;

  /* -------------------------------------------------------------------------- */
  /*                         INIT (SATU PINTU SAJA)                              */
  /* -------------------------------------------------------------------------- */

  /// Satu-satunya entry point untuk inisialisasi.
  ///
  /// [loadMasters] jika true akan memuat seluruh master (procedures, groups, levels, dsb)
  /// sebelum mengambil list log praktik pertama kali.
  Future<void> init({
    int? mahasiswaId,
    int? universityId,
    required int statusId,
    String? rumahSakitIdForKonsulen,
    int perPage = 10,
    bool loadMasters = true,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      // 1) Optional: load semua master dulu
      if (loadMasters) {
        await Future.wait([
          _loadProcedures(),
          _loadProcedureGroups(),
          _loadLevelsDifficulty(),
          _loadLevelsEntrustment(),
          _loadSupervisors(),
          if (rumahSakitIdForKonsulen != null &&
              rumahSakitIdForKonsulen.isNotEmpty)
            _loadKonsulenByRumahSakit(rumahSakitIdForKonsulen),
        ]);
      }

      // 2) Build base request untuk list
      _page = 1;
      _hasMore = true;
      _items = [];
      _error = null;

      _baseReq = PracticalActivitiesLogRequestModel(
        usePaginator: true,
        getDataLengthPagitor: perPage,
        page: _page,
        filterData: true,
        keyName: "mahasiswaPraktik.mahasiswa.universitas.id|status.id",
        keyOperator: "=|=",
        keyValue: "$universityId|$statusId",
        orderBy: "tanggal_waktu_log",
        orderType: "desc",
        showRelatedData: true,
        showTimeStamp: true,
        makeVisibleTimeStamp: "created_at",
        additionalRelations: const [
          "mahasiswaPraktik.rumahSakit",
          "mahasiswaPraktik.mahasiswa",
          "mahasiswaPraktik.mahasiswa.user",
          "rating.rater",
          "rating.rate",
        ],
        excludedRelations: const [
          "mahasiswaPraktik.rumahSakit",
          "mahasiswaPraktik",
          "status",
          "tindakan",
          "konsulen",
          "rating.rater",
          "rating.rate",
        ],
        flattenKeys: const [
          "mahasiswaPraktik.rumahSakit.nama:lokasi_ptaktik_mhs",
          "konsulen.nama",
          "status.name",
          "tindakan.nama",
          "rating.rater.name:rater_name",
          "rating.rate.name:rate_name",
          "rating.rate.type:rate_type",
        ],
        excludeColumn: const [
          "mahasiswa_praktik_id",
          "status_id",
          "tindakan_id",
          "konsulen_id",
          "rating.rating_id",
          "rating.rater_type",
          "rating.rater_id",
          "rating.log_kegiatan_praktik_id",
        ],
      );

      // 3) Fetch halaman pertama
      await _loadPracticalActivitiesLog(reset: true);

      if (loadMasters) {
        // ToastUtil.showShortToast('Master + list praktik siap ✔');
      } else {
        // ToastUtil.showShortToast('List praktik siap ✔');
      }
    } catch (e) {
      _error = e.toString();
      // ToastUtil.showShortToast('Gagal memuat data awal ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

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

  // ganti method ini supaya seragam dengan pattern _loadResidentPpds()
  Future<void> loadKonsulenOnlyByStoredHospital() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final rsIdStr = await _readHospitalId();
      // fallback aman kalau belum ada -> pakai "2" (atau ganti sesuai kebutuhanmu)
      final rsId = (rsIdStr == null || rsIdStr.isEmpty) ? '' : rsIdStr;

      // debug
      debugPrint('[EpaVM] rsId="$rsId" (loadKonsulenOnlyByStoredHospital)');

      await _loadKonsulenByRumahSakit(rsId);

      // ToastUtil.showShortToast('Load konsulen sukses ✔');
    } catch (e) {
      _error = e.toString();
      // ToastUtil.showShortToast('Load konsulen gagal ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
  /*                                LIST (PAGING)                               */
  /* -------------------------------------------------------------------------- */

  /// Refresh (pull-to-refresh)
  Future<void> refresh() async {
    _page = 1;
    _hasMore = true;
    await _loadPracticalActivitiesLog(reset: true);
  }

  /// Load more (infinite scroll)
  Future<void> loadMore() async {
    if (_loadingMore || !_hasMore) return;
    _loadingMore = true;
    notifyListeners();

    _page += 1;
    await _loadPracticalActivitiesLog(reset: false);

    _loadingMore = false;
    notifyListeners();
  }

  /// Ubah page size lalu refresh
  Future<void> setPerPage(int perPage) async {
    _baseReq = _baseReq.copyWith(getDataLengthPagitor: perPage, page: 1);
    _page = 1;
    _hasMore = true;
    await _loadPracticalActivitiesLog(reset: true);
  }

  Future<void> loadProcedureGroupsOnly() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final req = ProcedureGroupActionRequestModel(
        showRelatedData: true,
        excludeColumn: const ['desc', 'tindakan.group_id'],
      );

      final resp = await _groupApi.call(req);
      _groups = resp;

      // ToastUtil.showShortToast('Load Procedure Groups sukses ✔');
    } catch (e) {
      _error = e.toString();
      _groups = null;
      // ToastUtil.showShortToast('Load Procedure Groups gagal ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Core fetch
  Future<void> _loadPracticalActivitiesLog({required bool reset}) async {
    if (reset) {
      _loading = true;
      _error = null;
      notifyListeners();
    }

    try {
      final req = _baseReq.copyWith(page: _page);
      final resp = await _activitiesApi.call(req);

      _resp = resp;
      final list = resp.data;

      if (reset) {
        _items = list;
      } else {
        _items = [..._items, ...list];
      }

      // paging guard
      final totalPages = resp.meta.totalPages;
      _hasMore = totalPages <= 0 ? false : _page < totalPages;

      if (reset) {
        // ToastUtil.showShortToast('Load log praktik sukses ✔');
      }
    } catch (e) {
      _error = e.toString();
      if (reset) _items = [];
      _hasMore = false;
      // ToastUtil.showShortToast('Load log praktik gagal ❌');
    } finally {
      if (reset) {
        _loading = false;
        notifyListeners();
      }
    }
  }

  /* -------------------------------------------------------------------------- */
  /*                          LOADERS MASTER (FORM EPA)                         */
  /* -------------------------------------------------------------------------- */

  Future<void> _loadProcedures() async {
    final req = ProcedureRequestModel();
    final resp = await _procedureApi.call(req);
    _procedures = resp;
  }
  // lib/features/ppds/practical_activities/presentation/view_model/practical_activities_log_vm.dart

  Future<void> loadProcedures() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final req = ProcedureRequestModel();
      final resp = await _procedureApi.call(req);
      _procedures = resp;
    } catch (e) {
      _error = e.toString();
      _procedures = null;
      // ToastUtil.showShortToast('Load procedures gagal ❌');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _loadProcedureGroups() async {
    final req = ProcedureGroupActionRequestModel(
      showRelatedData: true,
      excludeColumn: const ['desc', 'tindakan.group_id'],
    );
    final resp = await _groupApi.call(req);
    _groups = resp;
  }

  Future<void> _loadLevelsDifficulty() async {
    final req = LevelOfComplexityRequestModel(
      filterData: true,
      keyName: "type",
      keyOperator: "=",
      keyValue: "difficulty",
      orderBy: "order",
      orderType: "asc",
    );
    final resp = await _levelApi.call(req);
    _levelsDifficulty = resp;
  }

  Future<void> _loadLevelsEntrustment() async {
    final req = LevelOfComplexityRequestModel(
      filterData: true,
      keyName: "type",
      keyOperator: "=",
      keyValue: "entrustment", // ganti sesuai BE bila beda
      orderBy: "order",
      orderType: "asc",
    );
    final resp = await _levelApi.call(req);
    _levelsEntrustment = resp;
  }

  Future<void> _loadSupervisors() async {
    final req = SupervisorRequestModel();
    final resp = await _supervisorApi.call(req);
    _supervisors = resp as SupervisorResponseModel?;
  }

  Future<void> _loadKonsulenByRumahSakit(String rumahSakitId) async {
    final req = KonsulenRequestModel(
      showRelatedData: false,
      filterData: true,
      keyName: "rumahSakits.id",
      keyOperator: "=",
      keyValue: rumahSakitId,
      orderBy: "id",
      orderType: "asc",
    );
    final resp = await _konsulenApi.call(req);
    _konsulens = resp;
  }

  /* -------------------------------------------------------------------------- */
  /*                             SUBMIT CREATE LOG                              */
  /* -------------------------------------------------------------------------- */

  Future<CreateProcedureLogResponseModel?> submit(
    CreateProcedureLogRequestModel payload,
  ) async {
    try {
      final resp = await _createLogApi.call(payload);
      ToastUtil.showShortToast('Create procedure log succes ✔');
      return resp;
    } catch (e) {
      _error = e.toString();
      ToastUtil.showShortToast('Create procedure log failed ❌');
      notifyListeners();
      return null;
    }
  }
}
