import 'package:flutter/cupertino.dart';
import 'package:urolog/app/constants/app_constants.dart';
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

  final List<String> iconPathsKonsulen = [
    Assets.icons.coloredEpaCardIcon,
    Assets.icons.coloredProceduredPerfIcon,
  ];

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchGrafikashboardKonsulen() async {
    _isLoading = true;
    notifyListeners();
    try {
      // Simulate a network call or data fetching
      await Future.delayed(const Duration(seconds: 2));

      // Update numbers with fetched data (dummy data for example)
      numbers[0] = 42; // Example value for EPA Assessed
      numbers[1] = 15; // Example value for Research Assessed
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
