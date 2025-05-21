

import 'package:flutter/cupertino.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/home/presentation/widgets/card_icon.dart';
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
    'Entrustable Professional Activity (EPA) Procedure Log',
    'Research',
    'Repository',
    'MINI CEX',
  ];

  final List<int> numbers = [0, 0, 0, 0];

  final List<String> texts = [
    "EPA Assesed",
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

  int _selectedTab = 0;
  int get selectedTab => _selectedTab;

  void setSelectedTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }
}