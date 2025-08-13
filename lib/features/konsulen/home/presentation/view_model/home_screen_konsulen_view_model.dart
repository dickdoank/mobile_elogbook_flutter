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

  void setSelectedTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }
}
