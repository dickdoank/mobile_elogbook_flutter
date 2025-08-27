import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/features/ppds/home/data/repositories/dashboard_ppds_rx.dart';
import 'package:urolog/features/ppds/home/data/repositories/dashboard_graphic_rx.dart';
import 'package:urolog/features/ppds/home/data/repositories/dashboard_ppds_rx.dart';
import 'package:urolog/features/ppds/home/model/dashboard_ppds_response.dart';
import 'package:urolog/features/ppds/home/model/procedure_log_chart_response_model.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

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
    String showupChart,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();

      final dashboarGraphicdRx = DashboardGraphicRx(
        empty: ProcedureLogChartResponseModel(),
        dataFetcher: BehaviorSubject<ProcedureLogChartResponseModel>(),
      );

      final procedureLogChartData = await dashboarGraphicdRx.api
          .getProcedureLogChart(
            periodicFilter: period,
            showUpChart: showupChart,
          );
      final responseData = procedureLogChartData.data;

      procedureLogData = responseData?.procedureLogChart.toJson() ?? {};

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Future<void> fetchDashboardData() async {
  //   try {
  //     _isLoading = true;
  //     notifyListeners();

  //     final dashboardRx = DashboardPPDSRx(
  //       empty: DashboardPpdsResponse(),
  //       dataFetcher: BehaviorSubject<DashboardPpdsResponse>(),
  //     );

  //     final dashboardData = await dashboardRx.fetchDashboardData();
  //     final responseData = dashboardData.data;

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
  //     _isLoading = false;
  //     notifyListeners();
  //   } catch (e) {
  //     _isLoading = false;
  //     notifyListeners();
  //     rethrow;
  //   }
  // }

  void setSelectedTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }
}
