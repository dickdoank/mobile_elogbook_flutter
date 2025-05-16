import 'dart:math';
import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart' as graphic;

class TabScreen extends StatefulWidget {
  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  const TabScreen({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'Day';

  final List<String> tabs = ['Procedure Log', 'Research', 'Exam Requirement'];
  final List<Color> tabColors = [
    Colors.lightBlue.shade300,
    Colors.lightGreen.shade300,
    Colors.purple.shade300,
  ];

  final List<Color> tabColorsUnselect = [
    Colors.lightBlue.shade100,
    Colors.lightGreen.shade100,
    Colors.purple.shade100,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: widget.selectedTab,
    );

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        widget.onTabChanged(_tabController.index);
        setState(() {});
      }
    });
  }

  @override
  void didUpdateWidget(covariant TabScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTab != _tabController.index) {
      _tabController.index = widget.selectedTab;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Outer container to provide border and radius for both tabs and content as a unit.
    return Center(
      child: Container(
        // The border radius matches both TabBar tabs and card content.
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // TabBar Row (no bottom margin or padding)
            FractionallySizedBox(
              widthFactor: 1,
              alignment: Alignment.centerLeft,
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = _tabController.index == index;
                  BorderRadius radius = BorderRadius.zero;
                  if (index == 0) {
                    radius = const BorderRadius.only(
                      topLeft: Radius.circular(14),
                    );
                  } else if (index == tabs.length - 1) {
                    radius = const BorderRadius.only(
                      topRight: Radius.circular(14),
                    );
                  }

                  return GestureDetector(
                    onTap: () {
                      _tabController.index = index;
                      widget.onTabChanged(index);
                      setState(() {});
                    },
                    child: Container(
                      // No margin, no padding on bottom
                      height: 50,
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? tabColors[index]
                                : tabColorsUnselect[index],
                        borderRadius: radius,
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      // More horizontal padding for better touch area
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            // No gap between TabBar and content
            Builder(
              builder: (context) {
                switch (widget.selectedTab) {
                  case 0:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      onPeriodChanged: (String value) {
                        setState(() {
                          _selectedPeriod = value;
                        });
                      },
                    );
                  case 1:
                    return const DetailsTabContent();
                  case 2:
                    return const SettingsTabContent();
                  default:
                    return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class GraphicBarSection extends StatelessWidget {
  final String selectedPeriod;
  final ValueChanged<String> onPeriodChanged;

  const GraphicBarSection({
    super.key,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  static const List<String> periods = ['Day', 'Month', 'Year'];

  static const Map<String, List<Map<String, dynamic>>> _dataByPeriod = {
    'Day': [
      {'tab': 'A', 'value': 12},
      {'tab': 'B', 'value': 8},
      {'tab': 'C', 'value': 15},
      {'tab': 'D', 'value': 6},
    ],
    'Month': [
      {'tab': 'A', 'value': 120},
      {'tab': 'B', 'value': 80},
      {'tab': 'C', 'value': 100},
      {'tab': 'D', 'value': 60},
    ],
    'Year': [
      {'tab': 'A', 'value': 100},
      {'tab': 'B', 'value': 800},
      {'tab': 'C', 'value': 1500},
      {'tab': 'D', 'value': 600},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFE3F2FD),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
      child: SizedBox(
        height: 250,
        child: Column(
          children: [
            // Period Tabs
            Padding(
              padding: const EdgeInsets.only(top: 8, left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:
                    periods.map((period) {
                      final bool isSelected = period == selectedPeriod;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: ChoiceChip(
                          label: Text(period),
                          selected: isSelected,
                          onSelected: (_) => onPeriodChanged(period),
                          selectedColor: const Color(0xFF1976D2),
                          backgroundColor: const Color(0xFFBBDEFB),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ),
            // Bar Chart
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Builder(
                  builder: (context) {
                    final chartData = _dataByPeriod[selectedPeriod]!;
                    // Debug print
                    print('Chart data: $chartData');

                    return graphic.Chart(
                      data: chartData,
                      variables: {
                        'tab': graphic.Variable(
                          accessor: (Map map) => map['tab'] as String,
                        ),
                        'value': graphic.Variable(
                          accessor: (Map map) => map['value'] as num,
                        ),
                      },
                      marks: [
                        graphic.IntervalMark(
                          position: graphic.Varset('tab') * graphic.Varset('value'),
                          color: graphic.ColorEncode(
                            value: const Color(0xFF1976D2),
                          ),
                          label: graphic.LabelEncode(
                            encoder: (tuple) => graphic.Label(
                              tuple['value'].toString(),
                              graphic.LabelStyle(
                                textStyle: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          transition: graphic.Transition(
                              duration: const Duration(seconds: 17),
                              curve: Curves.elasticOut),
                          entrance: {graphic.MarkEntrance.y},
                          elevation: graphic.ElevationEncode(value: 5),
                        ),
                      ],
                      transforms: [
                        graphic.Sort(
                            compare: (tuple1, tuple2) =>
                            tuple1['value'] - tuple2['value'])
                      ],
                      axes: [
                        graphic.Defaults.horizontalAxis,
                        graphic.Defaults.verticalAxis,
                      ],
                      coord: graphic.RectCoord(),
                    );

                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailsTabContent extends StatelessWidget {
  const DetailsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF1F8E9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
      child: const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'Details Section',
            style: TextStyle(color: Color(0xFF33691E)),
          ),
        ),
      ),
    );
  }
}

class SettingsTabContent extends StatelessWidget {
  const SettingsTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF3E0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
      child: const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'Settings Section',
            style: TextStyle(color: Color(0xFFEF6C00)),
          ),
        ),
      ),
    );
  }
}
