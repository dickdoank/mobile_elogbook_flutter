import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/konsulen/home/data/repositories/dashboard_card_konsulen_rx.dart';
import 'package:urolog/features/konsulen/home/data/repositories/dashboard_grafik_konsulen_rx.dart';
import 'package:urolog/features/konsulen/home/model/DashboardCardKonsulenResponse.dart';
import 'package:urolog/features/konsulen/home/model/dasboard_grafik_konsulen_response.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

class HomeScreenKonsulenViewModel extends ChangeNotifier {
  final String name = appData.read(kKeyName);
  final String roleName = appData.read(kKeyRoleName);
  final String semester = appData.read(kKeySemesterName) ?? '';
  final String university = appData.read(kKeyUniversityName) ?? '';
  final String majorName = appData.read(kKeyMajorName) ?? '';

  final List<String> cardTexts = [
    'Left Card',
    'Center Card',
    'Right Card',
    'Card 4',
    'Card 5',
  ];

  final List<String> cardListItems = [
    'EPA Assessment',
    'Research',
    'Repository',
    'MINI CEX',
  ];
  final List<String> repositoryListItems = [
    'Teaching Staff',
    'Resident',
    'EPA Assessment',
  ];

  // ======= Dashboard cards (summary) =======
  List<Map<String, dynamic>> datas = [<String, dynamic>{}, <String, dynamic>{}];

  Map<String, dynamic> grafikDataDasboard = {};
  List<int> numbers = [0, 0];

  final List<String> texts = ["EPA Assessed", "Research Assessed"];

  List<int?> get setupIdsFromGroupKonsulen => [
    _lastCardGroup?.epaAssessed?.setupId,
    _lastCardGroup?.researchCompleted?.setupId,
  ];

  final List<String> iconPathsKonsulen = [
    Assets.icons.coloredEpaCardIcon,
    Assets.icons.coloredProceduredPerfIcon,
  ];

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Simpan group terakhir buat ambil setupId per kartu
  CardCountGroub? _lastCardGroup;
  CardCountGroub? get group => _lastCardGroup;

  // ======= Dashboard Cart (summary) Konsulen =======
  Future<void> fetchGrafikashboardKonsulen(
    String period,
    String showUpChart,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();
      debugPrint(
        "➡️ Request Body: {periodicFilter: $period, showUpChart: $showUpChart}",
      );

      final dashboardRx = DashboarGrafikdKonsulenRx(
        empty: DasboardGrafikKonseulenResponse.empty(),
        dataFetcher: BehaviorSubject<DasboardGrafikKonseulenResponse>(),
      );

      final resp = await dashboardRx.api.getProcedureLogChartKonsulen(
        periodicFilter: period,
        showUpChart: showUpChart,
      );

      debugPrint("✅ [Dashboard] Response berhasil diterima");
      debugPrint("📊 Response Data: ${resp.toJson()}");
      // Ambil node sesuai kunci: 'procedureLogChart' | 'researchChart'
      final dataNode = (resp.data ?? DashboardChartKonsulenData.empty())
          .chartByKey(showUpChart);

      List<String> labels = List<String>.from(dataNode.labels);
      List<int> values = List<int>.from(dataNode.data);

      // ✅ Fallback agar chart tidak crash ketika kosong / mismatch
      final bool emptyOrMismatch =
          labels.isEmpty || values.isEmpty || labels.length != values.length;
      if (emptyOrMismatch) {
        labels = const ['-'];
        values = const [0];
      }
      grafikDataDasboard = {'labels': labels, 'data': values};
    } catch (e) {
      // Fallback aman saat error
      grafikDataDasboard = {
        'labels': const ['-'],
        'data': const [0],
      };
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSelectedTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  // ======= SUMMARY CARDS =======
  Future<void> fetchDashboardCardsKonsulen() async {
    _isLoading = true;
    notifyListeners();

    try {
      final rx = DashboardCardKonsulenRx(
        empty: DashboardCardKonsulenResponse(),
        dataFetcher: BehaviorSubject<DashboardCardKonsulenResponse>(),
      );

      final resp = await rx.fetchDashboardData();

      int toInt(dynamic v) {
        if (v == null) return 0;
        if (v is int) return v;
        if (v is double) return v.toInt();
        if (v is String) return int.tryParse(v) ?? 0;
        return 0;
      }

      final group = resp.data?.cardCountGroub;
      _lastCardGroup = group;
      // final researchCompletedCount = _toInt(group?.researchCompleted?.count);
      // numbers = [epaAssessedCount, researchCompletedCount];
      final epaAssessedCount = toInt(group?.epaAssessed?.count);
      numbers = [
        epaAssessedCount,
        // researchCompletedCount,
      ];

      datas = [
        {'title': texts[0], 'icon': iconPathsKonsulen[0], 'value': numbers[0]},
        {'title': texts[1], 'icon': iconPathsKonsulen[1], 'value': numbers[1]},
      ];
    } catch (e) {
      numbers = [0, 0];
      datas = [
        {'title': texts[0], 'icon': iconPathsKonsulen[0], 'value': 0},
        {'title': texts[1], 'icon': iconPathsKonsulen[1], 'value': 0},
      ];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
