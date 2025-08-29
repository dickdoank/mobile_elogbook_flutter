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
  Map<String, dynamic> grafikDataDasboard = {};
  final List<int> numbers = [0, 0];

  final List<String> texts = ["EPA Assessed", "Research Assessed"];


  final List<String> iconPathsKonsulen = [
    Assets.icons.coloredEpaCardIcon,
    Assets.icons.coloredProceduredPerfIcon,
  ];

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchGrafikashboardKonsulen(
      String period,
      String showUpChart,
      ) async {
       try {
      _isLoading = true;
      notifyListeners();
      debugPrint("➡️ Request Body: {periodicFilter: $period, showUpChart: $showUpChart}");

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
      final dataNode = (resp.data ?? DashboardChartKonsulenData.empty()).chartByKey(
        showUpChart,
      );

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
}

