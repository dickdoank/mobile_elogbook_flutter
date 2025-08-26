import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/konsulen/home/data/repositories/dashboard_grafik_konsulen_rx.dart';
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

  final List<int> numbers = [0, 0];

  final List<String> texts = ["EPA Assessed", "Research Assessed"];
  Map<String, dynamic> grafikDataDasboard = {};

  final List<String> iconPathsKonsulen = [
    Assets.icons.coloredEpaCardIcon,
    Assets.icons.coloredProceduredPerfIcon,
  ];

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchGrafikashboardKonsulen(String periodicFilter) async {
    _isLoading = true;
    notifyListeners();
    try {
      // Simulate a network call or data fetching
      final dashboardRx = DashboarGrafikdKonsulenRx(
        empty: DasboardGrafikKonseulenResponse(),
        dataFetcher: BehaviorSubject<DasboardGrafikKonseulenResponse>(),
      );
      final dasboardGrafikKonsulen = await dashboardRx.api
          .getProcedureLogChartKonsulen(periodicFilter);
      final responseData = dasboardGrafikKonsulen.data;
      grafikDataDasboard = responseData?.procedureLogChart!.toJson() ?? {};
      // buat sementara kita kasih paksa dulu tanpa nilai default null

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void setSelectedTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }
}
