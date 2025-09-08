// lib/features/ppds/mini_cex/presentation/view_model/mini_cex_list_view_model.dart
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/utils/di.dart';
import 'package:urolog/utils/toast.dart';

// Dashboard
import 'package:urolog/features/ppds/home/data/repositories/dashboard_ppds_rx.dart';
import 'package:urolog/features/ppds/home/model/dashboard_ppds_response.dart';

// ===== Requests
import 'package:urolog/database/model/mini_cex/exam_index_request_model.dart';
import 'package:urolog/database/model/mini_cex/division_exam_request_model.dart';
import 'package:urolog/database/model/mini_cex/rating_mini_cex_request_model.dart';
import 'package:urolog/database/model/mini_cex/create_exam_request_model.dart';
import 'package:urolog/database/model/konsulen/konsulen_reqyest_model.dart';
import '../../../../../database/model/procedure/level_of_complexity_request_model.dart';

// ===== Responses
import 'package:urolog/features/ppds/mini_cex/model/exam_index_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/division_exam_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/rating_mini_cex_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/patient_type_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/focus_exam_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/location_response_model.dart';
import 'package:urolog/features/ppds/mini_cex/model/create_mini_cex_response_model.dart'
    as cmc;
import '../../../epa_assessment/model/konsulen_response_response_model.dart';
import '../../../epa_assessment/model/level_of_complexity_response_model.dart';

// ===== APIs (yang belum ada Rx general)
import '../../data/repositories/mini_cex_log_detail_rx.dart';
import '../../data/services/division_exam_api.dart';
import '../../../epa_assessment/data/services/konsulen_api.dart';
import '../../../epa_assessment/data/services/level_of_complexity_api.dart';

// ===== Rx repositories (dipakai konsisten)
import 'package:urolog/features/ppds/mini_cex/data/repositories/exam_index_rx.dart';
import 'package:urolog/features/ppds/mini_cex/data/repositories/rating_mini_cex_rx.dart';
import 'package:urolog/features/ppds/mini_cex/data/repositories/patient_type_rx.dart';
import 'package:urolog/features/ppds/mini_cex/data/repositories/focus_exam_rx.dart';
import 'package:urolog/features/ppds/mini_cex/data/repositories/location_rx.dart';
import 'package:urolog/features/ppds/mini_cex/data/repositories/create_mini_cex_rx.dart';

import '../../model/mini_cex_detail_log_response_model.dart';

/// ViewModel gabungan:
/// - Dashboard cards
/// - Master & submit Mini-CEX (via Rx)
class MiniCexListViewModel extends ChangeNotifier {
  // ===== Profile (sudah ada)
  final String name = appData.read(kKeyName);
  final String roleName = appData.read(kKeyRoleName);
  final String semester = appData.read(kKeySemesterName) ?? '';
  final String university = appData.read(kKeyUniversityName) ?? '';
  final String majorName = appData.read(kKeyMajorName) ?? '';

  // ===== UI static (sudah ada)
  final List<String> cardTexts = [
    'Left Card',
    'Center Card',
    'Right Card',
    'Card 4',
    'Card 5',
  ];
  final List<String> cardListItems = [
    'Entrustable Professional Activity (EPA) Procedure Log',
    'Research',
    'Repository',
    'MINI CEX',
  ];
  final List<String> procedureLogListItems = [
    'Active Mini CEX',
    'Completed Mini CEX',
    'Rejected Mini CEX',
  ];
  final List<String> repositoryListItems = [
    'Teaching Staff',
    'Resident',
    'EPA Assessment',
  ];
  final List<String> repository = [
    'Teaching Staff',
    'Resident',
    'EPA Assessment',
  ];

  List<Map<String, dynamic>> datas = [
    <String, dynamic>{},
    <String, dynamic>{},
    <String, dynamic>{},
    <String, dynamic>{},
  ];
  List<int> numbers = [0, 0, 0, 0];

  final List<String> texts = [
    "EPA Assessed",
    "Procedures Performed",
    "Research Completed",
    "Competency Reached",
  ];
  final List<String> iconPaths = [
    'assets/icons/epa_icon.svg',
    'assets/icons/procedures_icon.svg',
    'assets/icons/research_icon.svg',
    'assets/icons/completed_icon.svg',
  ];
  // ===== Mini-CEX Log Detail state
  MiniCexLogDetailResponseModel? _miniCexDetailResp;
  bool _loadingMiniCexDetail = false;
  String? _miniCexDetailError;

  MiniCexLogDetailResponseModel? get miniCexDetailResp => _miniCexDetailResp;
  bool get loadingMiniCexDetail => _loadingMiniCexDetail;
  String? get miniCexDetailError => _miniCexDetailError;

  // convenience getter kalau sering butuh langsung datanya
  MiniCexLogResponseData? get miniCexDetailData => _miniCexDetailResp?.data;
  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  // ===== State umum
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _error;

  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get error => _error;

  // ===== Dashboard
  // Future<void> fetchDashboardData() async {
  //   try {
  //     _isLoading = true;
  //     notifyListeners();

  //     // // final dashboardRx = DashboardPPDSRx(
  //     // //   empty: DashboardPpdsResponse(),
  //     // //   dataFetcher: BehaviorSubject<DashboardPpdsResponse>(),
  //     // // );
  //     // final dashboardData = await dashboardRx.fetchDashboardData();
  //     // final responseData = dashboardData.data;

  //     datas = [
  //       responseData?.procedureLogChart?.toJson() ?? {},
  //       responseData?.researchChart?.toJson() ?? {},
  //       responseData?.examRequiredChart?.toJson() ?? {},
  //       responseData?.cardCountGroub?.toJson() ?? {},
  //     ];

  //     numbers = [
  //       responseData?.cardCountGroub?.epaAssessed.count ?? 0,
  //       responseData?.cardCountGroub?.proceduresPerformed.count ?? 0,
  //       responseData?.cardCountGroub?.researchCompleted.count ?? 0,
  //       responseData?.cardCountGroub?.competencyReached.count ?? 0,
  //     ];
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }

  void setSelectedTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  // ===== Rx singletons
  late final ExamIndexRx _examIndexRx = ExamIndexRx(
    empty: ExamIndexResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      meta: Meta.empty(),
      data: const [],
    ),
    dataFetcher: BehaviorSubject<ExamIndexResponseModel>(),
  );

  late final RatingMiniCexRx _ratingRx = RatingMiniCexRx(
    empty: RatingMiniCexResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: BehaviorSubject<RatingMiniCexResponseModel>(),
  );

  late final PatientTypeRx _patientTypeRx = PatientTypeRx(
    empty: PatientTypeResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: BehaviorSubject<PatientTypeResponseModel>(),
  );

  late final FocusExamRx _focusExamRx = FocusExamRx(
    empty: FocusExamResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: BehaviorSubject<FocusExamResponseModel>(),
  );

  late final LocationRx _locationRx = LocationRx(
    empty: LocationResponseModel(
      status: 0,
      statusMessage: '',
      dataCount: 0,
      data: const [],
    ),
    dataFetcher: BehaviorSubject<LocationResponseModel>(),
  );

  late final CreateMiniCexRx _createMiniCexRx = CreateMiniCexRx(
    empty: cmc.CreateMiniCexResponseModel.empty(),
    dataFetcher: BehaviorSubject<cmc.CreateMiniCexResponseModel>(),
  );
  late final MiniCexLogDetailRx _miniCexLogDetailRx = MiniCexLogDetailRx(
    empty: MiniCexLogDetailResponseModel(
      status: 0,
      statusMessage: '',
      data: MiniCexLogResponseData.empty(),
    ),
    dataFetcher: BehaviorSubject<MiniCexLogDetailResponseModel>(),
  );
  // ===== APIs (sementara, belum ada Rx general padanannya)
  final _divisionExamApi = DivisionExamApi.instance;
  final _konsulenApi = KonsulenApi.instance;
  final _levelApi = LevelOfComplexityApi.instance;

  // ===== Data Mini-CEX
  RatingMiniCexResponseModel? _rating;
  PatientTypeResponseModel? _patientTypes;
  ExamIndexResponseModel? _examIndex;
  FocusExamResponseModel? _focusExam;
  DivisionExamResponseModel? _divisionExam;
  KonsulenResponseModel? _konsulens;
  LevelOfComplexityResponse? _complexity; // difficulty
  LocationResponseModel? _locations;

  RatingMiniCexResponseModel? get rating => _rating;
  PatientTypeResponseModel? get patientTypes => _patientTypes;
  ExamIndexResponseModel? get examIndex => _examIndex;
  FocusExamResponseModel? get focusExam => _focusExam;
  DivisionExamResponseModel? get divisionExam => _divisionExam;
  KonsulenResponseModel? get konsulens => _konsulens;
  LevelOfComplexityResponse? get complexityDifficulty => _complexity;
  LocationResponseModel? get locations => _locations;

  // ===== Init masters Mini-CEX
  Future<void> initMiniCexMasters({
    bool loadPatientTypes = true,
    bool loadFocusExam = true,

    // optional payloads dari caller
    ExamIndexRequestModel? examIndexReq,
    DivisionExamRequestModel? divisionReq,
    RatingMiniCexRequestModel? ratingReq,

    // tambahan
    String? konsulenRumahSakitId,
    bool loadLocation = false,
    bool loadComplexity = true,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final futures = <Future<void>>[];

      if (loadPatientTypes) futures.add(_loadPatientTypes());
      if (loadFocusExam) futures.add(_loadFocusExam());
      if (examIndexReq != null) futures.add(_loadExamIndex(examIndexReq));
      if (divisionReq != null) futures.add(_loadDivisionExam(divisionReq));
      if (ratingReq != null) futures.add(_loadRating(ratingReq));
      if (konsulenRumahSakitId != null && konsulenRumahSakitId.isNotEmpty) {
        futures.add(_loadKonsulen(konsulenRumahSakitId));
      }
      if (loadLocation) futures.add(_loadLocation());
      if (loadComplexity) futures.add(_loadComplexityDifficulty());

      await Future.wait(futures);
      ToastUtil.showShortToast('Master Mini-CEX siap ✔');
    } catch (e) {
      _error = e.toString();
      ToastUtil.showShortToast('Gagal memuat master Mini-CEX ❌');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ===== Loaders privat (via Rx bila tersedia)

  Future<void> _loadPatientTypes() async {
    final resp = await _patientTypeRx.call();
    _patientTypes = resp;
  }

  Future<void> _loadFocusExam() async {
    final resp = await _focusExamRx.call();
    _focusExam = resp;
  }

  Future<void> _loadExamIndex(ExamIndexRequestModel req) async {
    // gunakan ExamIndexRx.call(...) agar seragam
    final resp = await _examIndexRx.call(
      usePaginator: req.usePaginator,
      getDataLengthPagitor: req.getDataLengthPagitor ?? 10,
      page: req.page ?? 1,
      // useMhsId: req.useMhsId ?? false,  // (opsional; jika BE memakainya)
      orderBy: req.orderBy ?? 'id',
      orderType: req.orderType ?? 'asc',
      filterData: req.filterData,
      keyName: req.keyName ?? '',
      keyOperator: req.keyOperator ?? '',
      keyValue: req.keyValue ?? '',
      keyLogic: req.keyLogic,
      showRelatedData: req.showRelatedData,
      additionalRelations: req.additionalRelations ?? const [],
      excludedRelations: req.excludedRelations ?? const [],
      flattenKeys: req.flattenKeys ?? const [],
    );
    _examIndex = resp;
  }

  Future<void> _loadDivisionExam(DivisionExamRequestModel req) async {
    // belum ada Rx yang generik untuk division exam (DivisonExamRx di repo kamu
    // saat ini diset untuk "type=difficulty/entrustment"), jadi tetap pakai API:
    final resp = await _divisionExamApi.call(req);
    _divisionExam = resp;
  }

  Future<void> _loadRating(RatingMiniCexRequestModel req) async {
    // rating Rx yang ada saat ini sudah fix ke Satisfaction — kalau mau lebih fleksibel
    // kamu bisa tambah overload di RatingMiniCexRx agar menerima req dari caller.
    // Untuk sekarang, call API langsung lewat Rx default → lalu filter di UI jika perlu:
    final resp = await _ratingRx.call();
    _rating = resp;
  }

  Future<void> _loadKonsulen(String rumahSakitId) async {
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

  Future<void> _loadLocation() async {
    final resp = await _locationRx.call();
    _locations = resp;
  }

  Future<void> _loadComplexityDifficulty() async {
    final resp = await _levelApi.call(
      LevelOfComplexityRequestModel(
        filterData: true,
        keyName: "type",
        keyOperator: "=",
        keyValue: "difficulty",
        orderBy: "order",
        orderType: "asc",
      ),
    );
    _complexity = resp;
  }

  Future<void> loadMiniCexLogDetailBySlug(String slug) async {
    try {
      _loadingMiniCexDetail = true;
      _miniCexDetailError = null;
      notifyListeners();

      final resp = await _miniCexLogDetailRx.call(slug: slug);
      _miniCexDetailResp = resp;
    } catch (e) {
      _miniCexDetailError = e.toString();
      _miniCexDetailResp = MiniCexLogDetailResponseModel(
        status: 0,
        statusMessage: _miniCexDetailError,
        data: MiniCexLogResponseData.empty(),
      );
    } finally {
      _loadingMiniCexDetail = false;
      notifyListeners();
    }
  }

  // ===== Submit/Create Mini-CEX (via Rx)
  Future<cmc.CreateMiniCexResponseModel?> submitMiniCex(
    CreateExamRequestModel payload,
  ) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      final resp = await _createMiniCexRx.call(payload);
      return resp;
    } catch (e) {
      _error = e.toString();
      ToastUtil.showShortToast('Gagal membuat Mini-CEX ❌');
      return null;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  // ===== Khusus untuk MiniCexScreen: ambil exam index logged user (pakai Rx baru)
  ExamIndexResponseModel? _examResp;
  int _examTotal = 0;
  bool _loadingExam = false;
  String? _examError;

  ExamIndexResponseModel? get examResp => _examResp;
  int get examTotal => _examTotal;
  bool get loadingExam => _loadingExam;
  String? get examError => _examError;

  Future<void> loadExamIndexForLoggedUser({
    int page = 1,
    int perPage = 999,
  }) async {
    try {
      _loadingExam = true;
      _examError = null;
      notifyListeners();

      final dynamic authId = appData.read(kKeyUserID); // user.id
      final int? authUserId =
          (authId is int) ? authId : int.tryParse('$authId');

      // ==== IKUTI JSON TERBARU YANG KAMU KASIH ====
      // {
      //   "usePaginator": false,
      //   "getDataLengthPagitor": 10,
      //   "order_by": "id",
      //   "order_type": "asc",
      //   "page": 1,
      //   "filterData": true,
      //   "key_name": "mahasiswa_id|status.id",
      //   "key_operator": "=|=",
      //   "key_value": "5|21",
      //   "key_logic": "and",
      //   "showRelatedData": true,
      //   "additionalRelations": ["levelOfComplexity.rate","satisfying.rate","mahasiswa"],
      //   "excludedRelations": ["pelatihanMahasiswa"],
      //   "flatten_keys": ["mahasiswa.nama:agent_of_change_name","konsulen.nama"]
      // }
      //
      // → untuk logged user: mahasiswa.user.id bisa juga dipakai.
      //   Di sini aku pakai "mahasiswa.user.id|status.id" agar fleksibel:
      final keyName = 'mahasiswa.user.id|status.id';
      final keyOperator = '=|=';
      final keyLogic = 'and';
      final keyValue = '${authUserId ?? 0}|21'; // 21 = contoh "Completed"

      final resp = await _examIndexRx.call(
        usePaginator: false,
        getDataLengthPagitor: perPage,
        page: page,
        orderBy: 'id',
        orderType: 'asc',
        filterData: true,
        keyName: keyName,
        keyOperator: keyOperator,
        keyValue: keyValue,
        keyLogic: keyLogic,
        showRelatedData: true,
        additionalRelations: const [
          "levelOfComplexity.rate",
          "satisfying.rate",
          "mahasiswa",
        ],
        excludedRelations: const ["pelatihanMahasiswa"],
        flattenKeys: const [
          "mahasiswa.nama:agent_of_change_name",
          "konsulen.nama",
        ],
      );

      _examIndex = resp;
      _examResp = resp;
      _examTotal = resp.dataCount ?? 0;
    } catch (e) {
      _examError = e.toString();
      _examResp = null;
      _examTotal = 0;
    } finally {
      _loadingExam = false;
      notifyListeners();
    }
  }
}
