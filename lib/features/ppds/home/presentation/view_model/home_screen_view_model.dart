import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/ppds/home/data/repositories/dashboard_graphic_rx.dart';
import 'package:urolog/features/ppds/home/model/dashboard_chart_ppds_response.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

import '../../../../../database/model/dashboard/dashboard_card_ppds_detail_request_model.dart';
import '../../data/repositories/dashboard_card_ppds_detail_rx.dart';
import '../../data/repositories/dashboard_card_ppds_rx.dart';
import '../../model/dashboard_card_ppds_detail_response.dart';
import '../../model/dashboard_card_ppds_response.dart';

class HomeScreenViewModel extends ChangeNotifier {
  // ======= Profile / static text =======
  final String name = appData.read(kKeyName);
  final String roleName = appData.read(kKeyRoleName);
  final String semester = appData.read(kKeySemesterName) ?? '';
  final String university = appData.read(kKeyUniversityName) ?? '';
  final String majorName = appData.read(kKeyMajorName) ?? '';
  List<int?> cardSetupIds = [null, null, null, null];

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

  // ======= Dashboard cards (summary) =======
  List<Map<String, dynamic>> datas = [
    <String, dynamic>{},
    <String, dynamic>{},
    <String, dynamic>{},
    <String, dynamic>{},
  ];

  Map<String, dynamic> procedureLogData = {};
  List<int> numbers = [0, 0, 0, 0];

  final List<String> texts = [
    "EPA Assessed",
    "Procedures Performed",
    "Research Completed",
    "Competency Reached",
  ];
  List<int?> get setupIdsFromGroup => [
    _lastCardGroup?.epaAssessed?.setupId,
    _lastCardGroup?.proceduresPerformed?.setupId,
    _lastCardGroup?.researchCompleted?.setupId,
    _lastCardGroup?.competencyReached?.setupId,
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

  // Simpan group terakhir buat ambil setupId per kartu
  CardCountGroub? _lastCardGroup;
  CardCountGroub? get group => _lastCardGroup;
  // ======= Detail card state =======
  bool _isLoadingDetail = false;
  bool get isLoadingDetail => _isLoadingDetail;

  DashboardCardPpdsDetailResponse? _detailData;
  DashboardCardPpdsDetailResponse? get detailData => _detailData;

  // ======= Chart (procedure log) =======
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

      final dataNode = (resp.data ?? DashboardChartPPDSData.empty()).chartByKey(
        showUpChart,
      );

      List<String> labels = List<String>.from(dataNode.labels);
      List<int> values = List<int>.from(dataNode.data);

      final bool emptyOrMismatch =
          labels.isEmpty || values.isEmpty || labels.length != values.length;
      if (emptyOrMismatch) {
        labels = const ['-'];
        values = const [0];
      }

      procedureLogData = {'labels': labels, 'data': values};
    } catch (e) {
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

  // ======= SUMMARY CARDS =======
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
      _lastCardGroup = group;

      final epaAssessedCount = _toInt(group?.epaAssessed?.count);
      final proceduresPerformedCount = _toInt(
        group?.proceduresPerformed?.count,
      );
      final researchCompletedCount = _toInt(group?.researchCompleted?.count);
      final competencyReachedCount = _toInt(group?.competencyReached?.count);

      numbers = [
        epaAssessedCount,
        proceduresPerformedCount,
        researchCompletedCount,
        competencyReachedCount,
      ];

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

  // ======= DETAIL CARD =======

  // Helper ambil setupId dari index kartu (0..3)
  int? _getSetupIdByIndex(int index) {
    final g = _lastCardGroup;
    if (g == null) return null;
    switch (index) {
      case 0:
        return g.epaAssessed?.setupId;
      case 1:
        return g.proceduresPerformed?.setupId;
      case 2:
        return g.researchCompleted?.setupId;
      case 3:
        return g.competencyReached?.setupId;
      default:
        return null;
    }
  }

  // Panggil detail pakai index kartu
  // Future<void> fetchDashboardCardDetailByIndex(int index) async {
  //   final setupId = _getSetupIdByIndex(index);
  //   if (setupId == null) {
  //     return;
  //   }
  //   await fetchDashboardCardDetail(setupId: setupId);
  // }

  // Future<void> fetchDashboardCardDetail({required int setupId}) async {
  //   _isLoadingDetail = true;
  //   notifyListeners();

  //   try {
  //     final rx = DashboardCardPpdsDetailRx(
  //       empty: DashboardCardPpdsDetailResponse.empty(),
  //       dataFetcher: BehaviorSubject<DashboardCardPpdsDetailResponse>(),
  //     );

  //     final req = DashboardCardPpdsDetailRequestModel(setupId: setupId);
  //     final resp = await rx.call(setupId: setupId);

  //     _detailData = resp;
  //   } catch (e) {
  //     _detailData = DashboardCardPpdsDetailResponse.empty(e.toString());
  //   } finally {
  //     _isLoadingDetail = false;
  //     notifyListeners();
  //   }
  // }
}
