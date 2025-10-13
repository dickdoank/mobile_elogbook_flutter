import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/home/presentation/view_model/home_screen_konsulen_view_model.dart';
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
  Map<String, List<Map<String, dynamic>>> dataMap = {};

  final List<String> tabs = ['Procedure Log', 'Research'];
  final List<Color> tabColors = [
    const Color(0xFFBCDDFF),
    const Color(0xFFC1FFEB),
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
        _fetchTabData(_tabController.index);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchTabData(widget.selectedTab);
    });
  }

  Future<void> _fetchTabData(int tabIndex) async {
    final showUpChart = tabIndex == 0 ? 'procedureLogChart' : 'researchChart';
    final period = _selectedPeriod.toLowerCase();

    final vm = context.read<HomeScreenKonsulenViewModel>();
    await vm.fetchGrafikashboardKonsulen(period, showUpChart);

    if (!mounted) return;

    final resp = vm.grafikDataDasboard;
    var labels = (resp['labels'] as List?) ?? const [];
    var values = (resp['data'] as List?) ?? const [];

    if (labels.isEmpty || values.isEmpty || labels.length != values.length) {
      labels = const ['-'];
      values = const [0];
    }

    final parsed = transformToGraphicData(values, labels);
    setState(() {
      dataMap = {_selectedPeriod: parsed};
    });

    log('Tab $tabIndex | period=$period | labels=${labels.length}');
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildTabButton({
    required String text,
    required bool isSelected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.grey.shade200,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              topRight: Radius.circular(14),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeScreenKonsulenViewModel>();

    return Column(
      children: [
        /// --- Normal Tab Layout (rapat tanpa jarak tengah) ---
        Row(
          children: [
            _buildTabButton(
              text: tabs[0],
              isSelected: _tabController.index == 0,
              color: tabColors[0],
              onTap: () {
                _tabController.index = 0;
                widget.onTabChanged(0);
                _fetchTabData(0);
              },
            ),
            _buildTabButton(
              text: tabs[1],
              isSelected: _tabController.index == 1,
              color: tabColors[1],
              onTap: () {
                _tabController.index = 1;
                widget.onTabChanged(1);
                _fetchTabData(1);
              },
            ),
          ],
        ),

        /// --- Grafik ---
        GraphicBarSection(
          selectedPeriod: _selectedPeriod,
          dataByPeriod: dataMap,
          isLoading: vm.isLoading,
          onPeriodChanged: (String value) {
            setState(() => _selectedPeriod = value);
            _fetchTabData(_tabController.index);
          },
        ),
      ],
    );
  }
}
