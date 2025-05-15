
import 'package:flutter/material.dart';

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
                    return const GraphicBarSection();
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
  const GraphicBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFE3F2FD),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
      child: SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'Graphic Bar (replace with chart)',
            style: TextStyle(color: Color(0xFF084287)),
          ),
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