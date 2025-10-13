import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/graphic_bar_chart.dart';
import 'package:urolog/features/ppds/home/presentation/view_model/home_screen_view_model.dart';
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

  final List<String> tabs = const [
    'Procedure Log',
    'Research',
    'Exam Requirement',
  ];

  /// Warna tab (selected & unselected) agar mirip desain
  final List<Color> tabSelectedColors = const [
    Color(0xFFBFD7FF), // biru muda
    Color(0xFFCFF7E8), // hijau muda
    Color(0xFFDCC8FF), // ungu muda
  ];
  final List<Color> tabUnselectedColors = const [
    Color(0xFFE9F2FF),
    Color(0xFFEFFBF6),
    Color(0xFFF1E8FF),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: widget.selectedTab,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchTabData(_tabController.index);
    });

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        widget.onTabChanged(_tabController.index);
        setState(() {});
        _fetchTabData(_tabController.index);
      }
    });
  }

  @override
  void didUpdateWidget(covariant TabScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTab != _tabController.index) {
      _tabController.index = widget.selectedTab;
      _fetchTabData(_tabController.index);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchTabData(int tabIndex) async {
    final showUpChart = switch (tabIndex) {
      0 => 'procedureLogChart',
      1 => 'researchChart',
      2 => 'examRequiredChart',
      _ => 'procedureLogChart',
    };

    final period = _selectedPeriod.toLowerCase();

    final vm = context.read<HomeScreenViewModel>();
    await vm.fetchProcedureLogChartData(period, showUpChart);

    if (!mounted) return;

    final resp = vm.procedureLogData; // {'labels': [...], 'data': [...]}
    var labels = (resp['labels'] as List?) ?? const [];
    var values = (resp['data'] as List?) ?? const [];

    // fallback agar grafik aman
    if (labels.isEmpty || values.isEmpty || labels.length != values.length) {
      labels = const ['-'];
      values = const [0];
    }

    final parsed = transformToGraphicData(values, labels);
    setState(() {
      dataMap = {_selectedPeriod: parsed};
    });

    log(
      'Tab $tabIndex | showUpChart=$showUpChart | period=$period | labels=${labels.length} | values=${values.length}',
    );
  }

  /// ===== UI TABS (sesuai desain) =====
  Widget _buildPillTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final bool selected = _tabController.index == i;
          final bg = selected ? tabSelectedColors[i] : tabUnselectedColors[i];

          return Expanded(
            child: GestureDetector(
              onTap: () {
                if (_tabController.index != i) {
                  _tabController.index = i;
                  widget.onTabChanged(i);
                  setState(() {});
                  _fetchTabData(i);
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tabs[i],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.black : Colors.black54,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenViewModel>();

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
            // ===== Tabs pill style =====
            _buildPillTabs(),
            const SizedBox(height: 12),

            // ===== Chart section (tetap) =====
            Builder(
              builder: (context) {
                switch (_tabController.index) {
                  case 0:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      dataByPeriod: dataMap,
                      isLoading: vm.isLoading,
                      onPeriodChanged: (value) {
                        setState(() => _selectedPeriod = value);
                        _fetchTabData(_tabController.index);
                      },
                    );
                  case 1:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      dataByPeriod: dataMap,
                      isLoading: vm.isLoading,
                      onPeriodChanged: (value) {
                        setState(() => _selectedPeriod = value);
                        _fetchTabData(_tabController.index);
                      },
                    );
                  case 2:
                    return GraphicBarSection(
                      selectedPeriod: _selectedPeriod,
                      dataByPeriod: dataMap,
                      isLoading: vm.isLoading,
                      onPeriodChanged: (value) {
                        setState(() => _selectedPeriod = value);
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
