import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/features/ppds/home/data/repositories/dashboard_ppds_rx.dart';
import 'package:urolog/features/ppds/home/data/repositories/dashboard_graphic_rx.dart';
import 'package:urolog/features/ppds/home/model/dashboard_chart_ppds_response.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

import '../../data/repositories/dashboard_card_pprd_rx.dart';
import '../../model/dashboard_card_ppds_response.dart';

class HomeScreenViewModel extends ChangeNotifier {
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

  final List<String> procedureLogListItems = [
    'Active Assessment',
    'Accepted Assessment',
    'Expired Assessment',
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
  ]; // Remove final to allow updates

  Map<String, dynamic> procedureLogData = {};
  List<int> numbers = [0, 0, 0, 0];

  final List<String> texts = [
    "EPA Assessed",
    "Procedures Performed",
    "Research Completed",
    "Competency Reached",
  ];

  final List<String> iconPaths = [
    Assets.icons.coloredEpaCardIcon,
    Assets.icons.coloredProceduredPerfIcon,
    Assets.icons.coloredResearchIcon,
    Assets.icons.coloredCompetencyIcon,
  ];

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchProcedureLogChartData(
    String period,
    String showUpChart,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();

      final dashboarGraphicdRx = DashboardGraphicRx(
        empty: DashboardChartPPPDSResponseModel.empty(),
        dataFetcher: BehaviorSubject<DashboardChartPPPDSResponseModel>(),
      );

      final resp = await dashboarGraphicdRx.api.getProcedureLogChart(
        periodicFilter: period,
        showUpChart: showUpChart,
      );

      // Ambil node sesuai kunci: 'procedureLogChart' | 'researchChart' | 'examRequiredChart'
      final dataNode = (resp.data ?? DashboardChartPPDSData.empty()).chartByKey(
        showUpChart,
      );

      // Ambil labels & values
      List<String> labels = List<String>.from(dataNode.labels);
      List<int> values = List<int>.from(dataNode.data);

      // ✅ Fallback agar chart tidak crash ketika kosong / mismatch
      final bool emptyOrMismatch =
          labels.isEmpty || values.isEmpty || labels.length != values.length;
      if (emptyOrMismatch) {
        labels = const ['-'];
        values = const [0];
      }

      // Bentuk generik untuk widget chart
      procedureLogData = {'labels': labels, 'data': values};
    } catch (e) {
      // Fallback aman saat error
      procedureLogData = {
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

  Future<void> fetchDashboardCards() async {
    _isLoading = true;
    notifyListeners();

    try {
      final rx = DashboardCardPprdRx(
        empty: DashboardCardPpdsResponse(),
        dataFetcher: BehaviorSubject<DashboardCardPpdsResponse>(),
      );

      final resp = await rx.fetchDashboardData();

      int _toInt(dynamic v) {
        if (v == null) return 0;
        if (v is int) return v;
        if (v is double) return v.toInt();
        if (v is String) return int.tryParse(v) ?? 0;
        return 0;
      }

      final group = resp.data?.cardCountGroub;

      final epaAssessedCount = _toInt(group?.epaAssessed?.count);
      final proceduresPerformedCount = _toInt(
        group?.proceduresPerformed?.count,
      );
      final researchCompletedCount = _toInt(group?.researchCompleted?.count);
      final competencyReachedCount = _toInt(group?.competencyReached?.count);

      // Update angka kartu sesuai urutan texts/iconPaths
      numbers = [
        epaAssessedCount,
        proceduresPerformedCount,
        researchCompletedCount,
        competencyReachedCount,
      ];

      // Optional: siapkan map per kartu untuk UI
      datas = [
        {'title': texts[0], 'icon': iconPaths[0], 'value': numbers[0]},
        {'title': texts[1], 'icon': iconPaths[1], 'value': numbers[1]},
        {'title': texts[2], 'icon': iconPaths[2], 'value': numbers[2]},
        {'title': texts[3], 'icon': iconPaths[3], 'value': numbers[3]},
      ];
    } catch (e) {
      numbers = [0, 0, 0, 0];
      datas = [
        {'title': texts[0], 'icon': iconPaths[0], 'value': 0},
        {'title': texts[1], 'icon': iconPaths[1], 'value': 0},
        {'title': texts[2], 'icon': iconPaths[2], 'value': 0},
        {'title': texts[3], 'icon': iconPaths[3], 'value': 0},
      ];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
