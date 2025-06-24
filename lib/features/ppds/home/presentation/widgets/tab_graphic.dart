import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/graphic_bar_chart.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/period_tab_bar.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/period_tab_bar.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/utils/helper_methods.dart';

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
  String _selectedPeriod = 'Week';
  Map<String, dynamic> procedureLogData = {};
  Map<String, List<Map<String, dynamic>>> dataMap = {};
  // Removed invalid context usage at field level. Use inside build method.
  final List<String> tabs = ['Procedure Log', 'Research', 'Mini CEX'];
  final List<Color> tabColors = [
    AppColors.mainBlueColor,
    AppColors.mainGreenColor,
    AppColors.mainPurpleColor,
  ];
  final List<Color> tabColorsUnselect = [
    AppColors.mainBlueSecondColor,
    AppColors.mainGreenSecondColor,
    AppColors.mainPurpleSecondColor,
  ];

  late List<GlobalKey> tabKeys;
  List<double> tabWidths = [0, 0, 0];
  bool widthsMeasured = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: widget.selectedTab,
    );
    _fetchTabData(_tabController.index);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        widget.onTabChanged(_tabController.index);
        setState(() {});
        _fetchTabData(_tabController.index); // <-- Add your action here
      }
    });

    tabKeys = List.generate(tabs.length, (index) => GlobalKey());
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureWidths());
  }

  void _fetchTabData(int tabIndex) async {
    if (tabIndex == 0) {
      if (_selectedPeriod == 'Week') {
        // Fetch data for Procedure Log
        final vm = context.read<HomeScreenViewModel>();
        await vm.fetchProcedureLogChartData('week');

        setState(() {
          final resp = vm.procedureLogData;
          final week = transformToGraphicData(resp['data'], resp['labels']);
          dataMap = {'Week': week};
          log(dataMap.toString());
          _selectedPeriod = 'Week';
        });
      } else if (_selectedPeriod == 'Month') {
        // Fetch data for Procedure Log
        final vm = context.read<HomeScreenViewModel>();
        await vm.fetchProcedureLogChartData('month');

        setState(() {
          final resp = vm.procedureLogData;
          final month = transformToGraphicData(resp['data'], resp['labels']);
          dataMap = {'Month': month};
          log(dataMap.toString());
          _selectedPeriod = 'Month';
        });
      } else if (_selectedPeriod == 'Year') {
        // Fetch data for Procedure Log
        final vm = context.read<HomeScreenViewModel>();
        await vm.fetchProcedureLogChartData('year');

        setState(() {
          final resp = vm.procedureLogData;
          final year = transformToGraphicData(resp['data'], resp['labels']);
          dataMap = {'Year': year};
          log(dataMap.toString());
          _selectedPeriod = 'Year';
        });
      }

      // Fetch data for Procedure Log
      // Provider.of<HomeScreenViewModel>(
      //   context,
      //   listen: false,
      // ).fetchProcedureLogChartData();
    } else if (tabIndex == 1) {
      // Fetch data for Research
      // Provider.of<HomeScreenViewModel>(context, listen: false)
      //     .fetchResearchChartData();
    } else if (tabIndex == 2) {
      // Fetch data for Mini CEX
      // Provider.of<HomeScreenViewModel>(context, listen: false)
      //     .fetchMiniCexChartData();
    }

    // Example: API call (consider using async/await)
    // final result = await YourApi.getTabData(tab: tabs[tabIndex]);
    // setState(() { /* use result */ });
    // print("API call for tab $tabIndex: ${tabs[tabIndex]}");
  }

  @override
  void didUpdateWidget(covariant TabScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTab != _tabController.index) {
      _tabController.index = widget.selectedTab;
      _fetchTabData(_tabController.index);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureWidths());
  }

  void _measureWidths() {
    bool updated = false;
    for (var i = 0; i < tabKeys.length; i++) {
      final RenderBox? box =
          tabKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box != null && box.hasSize) {
        final tabWidth = box.size.width;
        if (tabWidths[i] != tabWidth) {
          tabWidths[i] = tabWidth;
          updated = true;
        }
      }
    }
    if (updated && mounted) {
      setState(() => widthsMeasured = true);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Compute left positions for reverse stack, -4 for each deeper tab.
  List<Widget> _buildTabStack() {
    List<Widget> stackTabs = [];
    final unselected =
        List<int>.generate(
          tabs.length,
          (i) => i,
        ).where((i) => i != _tabController.index).toList().reversed.toList();

    for (int stackIdx = 0; stackIdx < unselected.length; stackIdx++) {
      final index = unselected[stackIdx];
      final key = tabKeys[index];
      double left = 0.0;

      for (int i = 0; i < index; i++) {
        left += (tabWidths[i] > 0 ? tabWidths[i] : 100.0);
      }
      left -= 7.0 * index;

      stackTabs.add(
        Positioned(
          bottom: 0,
          left: left,
          top: 0,
          child: GestureDetector(
            onTap: () {
              _tabController.index = index;
              widget.onTabChanged(index);
              setState(() {});
              _fetchTabData(index);
            },
            child: Container(
              key: key,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: tabColorsUnselect[index],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  topRight: Radius.circular(14),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                tabs[index],
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Selected tab always on top, at its natural position
    double selectedLeft = 0.0;
    for (int i = 0; i < _tabController.index; i++) {
      selectedLeft += (tabWidths[i] > 0 ? tabWidths[i] : 100.0);
    }
    selectedLeft -= 7.0 * _tabController.index; // << necessary

    final selectedIndex = _tabController.index;
    stackTabs.add(
      Positioned(
        bottom: 0,
        left: selectedLeft,
        top: 0,
        child: GestureDetector(
          onTap: () {
            // already selected
          },
          child: Container(
            key: tabKeys[selectedIndex],
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: tabColors[selectedIndex],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              tabs[selectedIndex],
              style: const TextStyle(
                color: Colors.black,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );

    return stackTabs;
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();
    // Outer container
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FractionallySizedBox(
              widthFactor: 1,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                height: 40,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: _buildTabStack(),
                ),
              ),
            ),
            vm.isLoading
                ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                )
                : Builder(
                  builder: (context) {
                    switch (widget.selectedTab) {
                      case 0:
                        return GraphicBarSection(
                          selectedPeriod: _selectedPeriod,
                          dataByPeriod: dataMap,
                          onPeriodChanged: (String value) {
                            setState(() async {
                              _selectedPeriod = value;
                              _fetchTabData(_tabController.index);
                            });
                          },
                        );
                      case 1:
                        return GraphicBarSection(
                          selectedPeriod: _selectedPeriod,
                          onPeriodChanged: (String value) {
                            setState(() {
                              _selectedPeriod = value;
                            });
                          },
                        );
                      case 2:
                        return GraphicBarSection(
                          selectedPeriod: _selectedPeriod,
                          onPeriodChanged: (String value) {
                            setState(() {
                              _selectedPeriod = value;
                            });
                          },
                        );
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
