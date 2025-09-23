import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
import 'package:urolog/utils/di.dart';

class EthicalViolationScreen extends StatefulWidget {
  const EthicalViolationScreen({super.key});

  @override
  State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
}

class _EthicalViolationScreenState extends State<EthicalViolationScreen>
    with SingleTickerProviderStateMixin {
  String _searchQuery = "";
  int? _konsulenId;
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _konsulenId = appData.read(kKeyKonsulenId);
    _tabController = TabController(length: 2, vsync: this);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        if (_konsulenId != null) {
          final vm = context.read<EthicalViolationViewModel>();
          if (!vm.isLoading && vm.hasMore) {
            vm.fetchEthicalViolation(_konsulenId!);
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = EthicalViolationViewModel();
        if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
        return vm;
      },
      child: Consumer<EthicalViolationViewModel>(
        builder: (context, vm, _) {
          final filteredList =
              vm.students
                  .where(
                    (student) =>
                        student.nama != null &&
                        student.nama!.toLowerCase().contains(
                          _searchQuery.toLowerCase(),
                        ),
                  )
                  .toList();

          return Scaffold(
            appBar: AppBar(
              title: const Text("Ethical Violation - PPDS"),
              bottom: TabBar(
                controller: _tabController,
                tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                indicatorColor: Colors.white,
              ),
            ),
            body: TabBarView(
              controller: _tabController,
              children: [
                // TAB 1: Selects PPDS
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: "Cari PPDS...",
                          border: OutlineInputBorder(),
                        ),
                        onChanged:
                            (value) => setState(() => _searchQuery = value),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final student = filteredList[index];
                          return CardEthicalViolation(
                            student: student,
                            onTap: () => debugPrint("Selected ${student.nama}"),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                // TAB 2: History (contoh dummy)
                const Center(child: Text("History tab content here")),
              ],
            ),
          );
        },
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen> {
//   String _searchQuery = "";
//   int? _konsulenId;
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _konsulenId = appData.read(kKeyKonsulenId);

//     _scrollController.addListener(() {
//       if (_scrollController.position.pixels >=
//           _scrollController.position.maxScrollExtent - 100) {
//         if (_konsulenId != null) {
//           final vm = context.read<EthicalViolationViewModel>();
//           if (!vm.isLoading && vm.hasMore) {
//             vm.fetchEthicalViolation(_konsulenId!);
//           }
//         }
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) {
//         final vm = EthicalViolationViewModel();
//         if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
//         return vm;
//       },
//       child: Scaffold(
//         appBar: AppBar(title: const Text("Ethical Violation - PPDS")),
//         body: Consumer<EthicalViolationViewModel>(
//           builder: (context, vm, _) {
//             if (vm.isLoading && vm.students.isEmpty) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             final filteredList =
//                 vm.students
//                     .where(
//                       (student) => student.nama!.toLowerCase().contains(
//                         _searchQuery.toLowerCase(),
//                       ),
//                     )
//                     .toList();

//             return Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextField(
//                     decoration: const InputDecoration(
//                       prefixIcon: Icon(Icons.search),
//                       hintText: "Cari PPDS...",
//                       border: OutlineInputBorder(),
//                     ),
//                     onChanged: (value) => setState(() => _searchQuery = value),
//                   ),
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     controller: _scrollController,
//                     itemCount: filteredList.length + (vm.hasMore ? 1 : 0),
//                     itemBuilder: (context, index) {
//                       if (index >= filteredList.length) {
//                         return const Padding(
//                           padding: EdgeInsets.all(16.0),
//                           child: Center(child: CircularProgressIndicator()),
//                         );
//                       }

//                       final student = filteredList[index];
//                       return CardEthicalViolation(
//                         student: student,
//                         onTap: () => debugPrint("Selected ${student.nama}"),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
