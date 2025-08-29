import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/period_tab_bar.dart';

import '../../../../../utils/helper_methods.dart';
import 'graphic_bar_chart_konsulen.dart';

class TabScreenKonsulen extends StatefulWidget {
  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  const TabScreenKonsulen({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  State<TabScreenKonsulen> createState() => _TabScreenKonsulenState();
}

class _TabScreenKonsulenState extends State<TabScreenKonsulen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'Week';
  Map<String, dynamic> grafikDataDasboard = {};
  Map<String, List<Map<String, dynamic>>> dataMap = {};

  final List<String> tabs = ['Procedure Log', 'Research'];
  final List<Color> tabColors = [
    const Color(0xFFBCDDFF),
    const Color(0xFFC1FFEB),
  ];
  final List<Color> tabColorsUnselect = [
    Colors.lightBlue.shade100,
    Colors.lightGreen.shade100,
  ];

  late List<GlobalKey> tabKeys;
  List<double> tabWidths = [0, 0];
  bool widthsMeasured = false;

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
        _fetchTabData(_tabController.index); // <-- Add your action here
      }
    });

    tabKeys = List.generate(tabs.length, (index) => GlobalKey());
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureWidths());
  }

  void _fetchTabData(int tabIndex) async {
    // Example: API call (consider using async/await)
    // final result = await YourApi.getTabData(tab: tabs[tabIndex]);
    // setState(() { /* use result */ });
    final showUpChart = switch (tabIndex) {
      0 => 'procedureLogChart',
      1 => 'researchChart',
      _ => 'procedureLogChart',
    };

    // 2) period dari UI (Week/Month/Year -> week/month/year)
    final period = _selectedPeriod.toLowerCase();

    // 3) panggil VM
    final vm = context.read<HomeScreenKonsulenViewModel>();
    await vm.fetchGrafikashboardKonsulen(period, showUpChart);

    if (!mounted) return;

    // 4) mapping hasil ke data chart + handle empty
    final resp = vm.grafikDataDasboard; // {'labels': [...], 'data': [...]}

    // gunakan var agar bisa difallback
    var labels = (resp['labels'] as List?) ?? const [];
    var values = (resp['data'] as List?) ?? const [];

    // ✅ fallback agar graphic tidak crash saat kosong / mismatch
    if (labels.isEmpty || values.isEmpty || labels.length != values.length) {
      labels = const ['-'];
      values = const [0];
    }
    final parsed = transformToGraphicData(values, labels);
    setState(() {
      dataMap = {
        _selectedPeriod: parsed,
      }; // contoh: {'Week': [{'x':..., 'y':...}, ...]}
    });

    log(
      'Tab $tabIndex | showUpChart=$showUpChart | period=$period | labels=${labels.length} | values=${values.length}',
    );
  }

  @override
  void didUpdateWidget(covariant TabScreenKonsulen oldWidget) {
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
    // Outer container
    final vm = context.watch<HomeScreenKonsulenViewModel>();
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
            Builder(
              builder: (context) {
                switch (widget.selectedTab) {
                  case 0:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      dataByPeriod: dataMap,
                      isLoading: vm.isLoading,
                      onPeriodChanged: (String value) {
                        setState(() {
                          _selectedPeriod = value;
                        });
                        _fetchTabData(_tabController.index);
                      },
                    );
                  case 1:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      dataByPeriod: dataMap,
                      isLoading: vm.isLoading,
                      onPeriodChanged: (String value) {
                        setState(() {
                          _selectedPeriod = value;
                        });
                        _fetchTabData(_tabController.index);
                      },
                    );
                  case 2:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      dataByPeriod: dataMap,
                      isLoading: vm.isLoading,
                      onPeriodChanged: (String value) {
                        setState(() {
                          _selectedPeriod = value;
                        });
                        _fetchTabData(_tabController.index);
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
