import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/view/feedback_dialog.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/view/violation_dialog.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/utils/di.dart';

class EthicalViolationScreen extends StatefulWidget {
  const EthicalViolationScreen({super.key});

  @override
  State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
}

class _EthicalViolationScreenState extends State<EthicalViolationScreen>
    with SingleTickerProviderStateMixin {
  String _searchQueryPPDS = "";
  String _searchQueryHistory = "";
  int? _konsulenId;

  late TabController _tabController;

  final ScrollController _scrollControllerPPDS = ScrollController();
  final ScrollController _scrollControllerHistory = ScrollController();

  @override
  void initState() {
    super.initState();
    _konsulenId = appData.read(kKeyKonsulenId);
    _tabController = TabController(length: 2, vsync: this);

    // Infinite scroll PPDS
    _scrollControllerPPDS.addListener(() {
      final vm = context.read<EthicalViolationViewModel>();
      if (_scrollControllerPPDS.position.pixels >=
              _scrollControllerPPDS.position.maxScrollExtent - 100 &&
          !vm.isLoading &&
          vm.hasMore &&
          _konsulenId != null) {
        vm.fetchEthicalViolation(_konsulenId!);
      }
    });

    // Infinite scroll History
    _scrollControllerHistory.addListener(() {
      final vm = context.read<EthicalHistoryViewModel>();
      if (_scrollControllerHistory.position.pixels >=
              _scrollControllerHistory.position.maxScrollExtent - 100 &&
          !vm.isLoading &&
          vm.hasMore &&
          _konsulenId != null) {
        vm.fetchEthicalHistory(_konsulenId!);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollControllerPPDS.dispose();
    _scrollControllerHistory.dispose();
    super.dispose();
  }

  // Refresh function for both tabs
  Future<void> _refreshPPDS(EthicalViolationViewModel vm) async {
    if (_konsulenId != null) {
      vm.reset(); // reset list & pagination
      await vm.fetchEthicalViolation(_konsulenId!, isRefresh: true);
    }
  }

  Future<void> _refreshHistory(EthicalHistoryViewModel vm) async {
    if (_konsulenId != null) {
      vm.reset();
      await vm.fetchEthicalHistory(_konsulenId!, isRefresh: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<EthicalViolationViewModel>(
          create: (_) {
            final vm = EthicalViolationViewModel();
            if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
            return vm;
          },
        ),
        ChangeNotifierProvider<EthicalHistoryViewModel>(
          create: (_) {
            final vm = EthicalHistoryViewModel();
            if (_konsulenId != null) vm.fetchEthicalHistory(_konsulenId!);
            return vm;
          },
        ),
      ],
      child: Consumer2<EthicalViolationViewModel, EthicalHistoryViewModel>(
        builder: (context, ppdsVm, historyVm, _) {
          final filteredPPDS =
              ppdsVm.students
                  .where(
                    (s) =>
                        s.nama != null &&
                        s.nama!.toLowerCase().contains(
                          _searchQueryPPDS.toLowerCase(),
                        ),
                  )
                  .toList();

          final filteredHistory =
              historyVm.histories
                  .where(
                    (h) =>
                        h.mahasiswa!.nama != null &&
                        h.mahasiswa!.nama!.toLowerCase().contains(
                          _searchQueryHistory.toLowerCase(),
                        ),
                  )
                  .toList();

          return Scaffold(
            appBar: AppBar(
              leading: const BackButton(color: Colors.black),
              backgroundColor: Colors.white,
              title: const Text(
                'Ethical Violation',
                style: TextStyle(color: Colors.black),
              ),
              elevation: 0,
              centerTitle: true,
              bottom: TabBar(
                controller: _tabController,
                tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
                labelColor: Colors.black,
                unselectedLabelColor: Colors.black54,
                indicatorColor: Colors.blue,
              ),
            ),
            body: TabBarView(
              controller: _tabController,
              children: [
                // TAB 1: Selects PPDS
                RefreshIndicator(
                  onRefresh: () => _refreshPPDS(ppdsVm),
                  child: Column(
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
                              (value) =>
                                  setState(() => _searchQueryPPDS = value),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: _scrollControllerPPDS,
                          itemCount:
                              filteredPPDS.length + (ppdsVm.hasMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < filteredPPDS.length) {
                              final student = filteredPPDS[index];
                              return CardEthicalViolation(
                                student: student,
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder:
                                        (_) => ViolationDialogFinal(
                                          idMahasiswa: student.id.toString(),
                                        ),
                                  );
                                },
                              );
                            } else {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.0),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // TAB 2: History
                RefreshIndicator(
                  onRefresh: () => _refreshHistory(historyVm),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            hintText: "Cari history...",
                            border: OutlineInputBorder(),
                          ),
                          onChanged:
                              (value) =>
                                  setState(() => _searchQueryHistory = value),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          controller: _scrollControllerHistory,
                          itemCount:
                              filteredHistory.length +
                              (historyVm.hasMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index < filteredHistory.length) {
                              final item = filteredHistory[index];

                              // 👉 GestureDetector langsung di sini
                              return GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return FeedbackDialog(
                                        date: item.recordDate ?? "",
                                        time: "", // isi sesuai field model Anda
                                        assesedby: item.mahasiswa?.nama ?? "",
                                        notes:
                                            item.notes ??
                                            "Reno needs learn Bla, Bla, Bla, ...",
                                        audioUrl: item.feedback ?? "",
                                      );
                                    },
                                  );
                                },
                                child: CardEthicalHistory(item: item),
                              );
                            } else {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.0),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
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
// import 'package:urolog/features/konsulen/ethical_violation/presentation/view/feedback_dialog.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/view/violation_dialog.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen>
//     with SingleTickerProviderStateMixin {
//   String _searchQueryPPDS = "";
//   String _searchQueryHistory = "";
//   int? _konsulenId;

//   late TabController _tabController;

//   final ScrollController _scrollControllerPPDS = ScrollController();
//   final ScrollController _scrollControllerHistory = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _konsulenId = appData.read(kKeyKonsulenId);
//     _tabController = TabController(length: 2, vsync: this);

//     // Infinite scroll PPDS
//     _scrollControllerPPDS.addListener(() {
//       final vm = context.read<EthicalViolationViewModel>();
//       if (_scrollControllerPPDS.position.pixels >=
//               _scrollControllerPPDS.position.maxScrollExtent - 100 &&
//           !vm.isLoading &&
//           vm.hasMore &&
//           _konsulenId != null) {
//         vm.fetchEthicalViolation(_konsulenId!);
//       }
//     });

//     // Infinite scroll History
//     _scrollControllerHistory.addListener(() {
//       final vm = context.read<EthicalHistoryViewModel>();
//       if (_scrollControllerHistory.position.pixels >=
//               _scrollControllerHistory.position.maxScrollExtent - 100 &&
//           !vm.isLoading &&
//           vm.hasMore &&
//           _konsulenId != null) {
//         vm.fetchEthicalHistory(_konsulenId!);
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _scrollControllerPPDS.dispose();
//     _scrollControllerHistory.dispose();
//     super.dispose();
//   }

//   // Refresh function for both tabs
//   Future<void> _refreshPPDS(EthicalViolationViewModel vm) async {
//     if (_konsulenId != null) {
//       vm.reset(); // reset list & pagination
//       await vm.fetchEthicalViolation(_konsulenId!, isRefresh: true);
//     }
//   }

//   Future<void> _refreshHistory(EthicalHistoryViewModel vm) async {
//     if (_konsulenId != null) {
//       vm.reset();
//       await vm.fetchEthicalHistory(_konsulenId!, isRefresh: true);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider<EthicalViolationViewModel>(
//           create: (_) {
//             final vm = EthicalViolationViewModel();
//             if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
//             return vm;
//           },
//         ),
//         ChangeNotifierProvider<EthicalHistoryViewModel>(
//           create: (_) {
//             final vm = EthicalHistoryViewModel();
//             if (_konsulenId != null) vm.fetchEthicalHistory(_konsulenId!);
//             return vm;
//           },
//         ),
//       ],
//       child: Consumer2<EthicalViolationViewModel, EthicalHistoryViewModel>(
//         builder: (context, ppdsVm, historyVm, _) {
//           final filteredPPDS =
//               ppdsVm.students
//                   .where(
//                     (s) =>
//                         s.nama != null &&
//                         s.nama!.toLowerCase().contains(
//                           _searchQueryPPDS.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           final filteredHistory =
//               historyVm.histories
//                   .where(
//                     (h) =>
//                         h.mahasiswa!.nama != null &&
//                         h.mahasiswa!.nama!.toLowerCase().contains(
//                           _searchQueryHistory.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           return Scaffold(
//             appBar: AppBar(
//               leading: const BackButton(color: Colors.black),
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Ethical Violation',
//                 style: TextStyle(color: Colors.black),
//               ),
//               elevation: 0,
//               centerTitle: true,
//               bottom: TabBar(
//                 controller: _tabController,
//                 tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.black54,
//                 indicatorColor: Colors.blue,
//               ),
//             ),
//             body: TabBarView(
//               controller: _tabController,
//               children: [
//                 // TAB 1: Selects PPDS
//                 RefreshIndicator(
//                   onRefresh: () => _refreshPPDS(ppdsVm),
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: TextField(
//                           decoration: const InputDecoration(
//                             prefixIcon: Icon(Icons.search),
//                             hintText: "Cari PPDS...",
//                             border: OutlineInputBorder(),
//                           ),
//                           onChanged:
//                               (value) =>
//                                   setState(() => _searchQueryPPDS = value),
//                         ),
//                       ),
//                       Expanded(
//                         child: ListView.builder(
//                           controller: _scrollControllerPPDS,
//                           itemCount:
//                               filteredPPDS.length + (ppdsVm.hasMore ? 1 : 0),
//                           itemBuilder: (context, index) {
//                             if (index < filteredPPDS.length) {
//                               final student = filteredPPDS[index];
//                               return CardEthicalViolation(
//                                 student: student,
//                                 onTap: () {
//                                   showDialog(
//                                     context: context,
//                                     builder:
//                                         (_) => ViolationDialogFinal(
//                                           idMahasiswa: student.id.toString(),
//                                         ),
//                                   );
//                                 },
//                               );
//                             } else {
//                               return const Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 8.0),
//                                 child: Center(
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                   ),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // TAB 2: History
//                 RefreshIndicator(
//                   onRefresh: () => _refreshHistory(historyVm),
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: TextField(
//                           decoration: const InputDecoration(
//                             prefixIcon: Icon(Icons.search),
//                             hintText: "Cari history...",
//                             border: OutlineInputBorder(),
//                           ),
//                           onChanged:
//                               (value) =>
//                                   setState(() => _searchQueryHistory = value),
//                         ),
//                       ),
//                       Expanded(
//                         child: ListView.builder(
//                           controller: _scrollControllerHistory,
//                           itemCount:
//                               filteredHistory.length +
//                               (historyVm.hasMore ? 1 : 0),
//                           itemBuilder: (context, index) {
//                             if (index < filteredHistory.length) {
//                               final item = filteredHistory[index];
//                               return CardEthicalHistory(
//                                 item: item,
//                                 onTap: () {
//                                   showDialog(
//                                     context: context,
//                                     builder:
//                                         (_) => FeedbackDialog(
//                                           date: item.recordDate ?? "",
//                                           // time: item. ?? "15:20",
//                                           assesedby: item.mahasiswa?.nama ?? "",
//                                           notes:
//                                               item.notes ??
//                                               "Reno needs learn Bla, Bla, Bla, ...",
//                                           audioUrl: item.feedback ?? "",
//                                           time: '',
//                                         ),
//                                   );
//                                 },
//                               );
//                             } else {
//                               return const Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 8.0),
//                                 child: Center(
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                   ),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/view/violation_dialog.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen>
//     with SingleTickerProviderStateMixin {
//   String _searchQueryPPDS = "";
//   String _searchQueryHistory = "";
//   int? _konsulenId;

//   late TabController _tabController;

//   final ScrollController _scrollControllerPPDS = ScrollController();
//   final ScrollController _scrollControllerHistory = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _konsulenId = appData.read(kKeyKonsulenId);
//     _tabController = TabController(length: 2, vsync: this);

//     // Infinite scroll PPDS
//     _scrollControllerPPDS.addListener(() {
//       final vm = context.read<EthicalViolationViewModel>();
//       if (_scrollControllerPPDS.position.pixels >=
//               _scrollControllerPPDS.position.maxScrollExtent - 100 &&
//           !vm.isLoading &&
//           vm.hasMore &&
//           _konsulenId != null) {
//         vm.fetchEthicalViolation(_konsulenId!);
//       }
//     });

//     // Infinite scroll History
//     _scrollControllerHistory.addListener(() {
//       final vm = context.read<EthicalHistoryViewModel>();
//       if (_scrollControllerHistory.position.pixels >=
//               _scrollControllerHistory.position.maxScrollExtent - 100 &&
//           !vm.isLoading &&
//           vm.hasMore &&
//           _konsulenId != null) {
//         vm.fetchEthicalHistory(_konsulenId!);
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _scrollControllerPPDS.dispose();
//     _scrollControllerHistory.dispose();
//     super.dispose();
//   }

//   // Refresh function for both tabs
//   Future<void> _refreshPPDS(EthicalViolationViewModel vm) async {
//     if (_konsulenId != null) {
//       vm.reset();
//       await vm.fetchEthicalViolation(_konsulenId!);
//     }
//   }

//   Future<void> _refreshHistory(EthicalHistoryViewModel vm) async {
//     if (_konsulenId != null) {
//       vm.reset();
//       await vm.fetchEthicalHistory(_konsulenId!);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider<EthicalViolationViewModel>(
//           create: (_) {
//             final vm = EthicalViolationViewModel();
//             if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
//             return vm;
//           },
//         ),
//         ChangeNotifierProvider<EthicalHistoryViewModel>(
//           create: (_) {
//             final vm = EthicalHistoryViewModel();
//             if (_konsulenId != null) vm.fetchEthicalHistory(_konsulenId!);
//             return vm;
//           },
//         ),
//       ],
//       child: Consumer2<EthicalViolationViewModel, EthicalHistoryViewModel>(
//         builder: (context, ppdsVm, historyVm, _) {
//           final filteredPPDS =
//               ppdsVm.students
//                   .where(
//                     (s) =>
//                         s.nama != null &&
//                         s.nama!.toLowerCase().contains(
//                           _searchQueryPPDS.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           final filteredHistory =
//               historyVm.histories
//                   .where(
//                     (h) =>
//                         h.mahasiswa!.nama != null &&
//                         h.mahasiswa!.nama!.toLowerCase().contains(
//                           _searchQueryHistory.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           return Scaffold(
//             appBar: AppBar(
//               leading: const BackButton(color: Colors.black),
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Ethical Violation',
//                 style: TextStyle(color: Colors.black),
//               ),
//               elevation: 0,
//               centerTitle: true,
//               bottom: TabBar(
//                 controller: _tabController,
//                 tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.black54,
//                 indicatorColor: Colors.blue,
//               ),
//             ),
//             body: TabBarView(
//               controller: _tabController,
//               children: [
//                 // TAB 1: Selects PPDS
//                 RefreshIndicator(
//                   onRefresh: () => _refreshPPDS(ppdsVm),
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: TextField(
//                           decoration: const InputDecoration(
//                             prefixIcon: Icon(Icons.search),
//                             hintText: "Cari PPDS...",
//                             border: OutlineInputBorder(),
//                           ),
//                           onChanged:
//                               (value) =>
//                                   setState(() => _searchQueryPPDS = value),
//                         ),
//                       ),
//                       Expanded(
//                         child: ListView.builder(
//                           controller: _scrollControllerPPDS,
//                           itemCount:
//                               filteredPPDS.length + (ppdsVm.hasMore ? 1 : 0),
//                           itemBuilder: (context, index) {
//                             if (index < filteredPPDS.length) {
//                               final student = filteredPPDS[index];
//                               return CardEthicalViolation(
//                                 student: student,
//                                 onTap: () {
//                                   showDialog(
//                                     context: context,
//                                     builder:
//                                         (_) => ViolationDialogFinal(
//                                           idMahasiswa: student.id.toString(),
//                                         ),
//                                   );
//                                 },
//                               );
//                             } else {
//                               return const Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 8.0),
//                                 child: Center(
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                   ),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // TAB 2: History
//                 RefreshIndicator(
//                   onRefresh: () => _refreshHistory(historyVm),
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: TextField(
//                           decoration: const InputDecoration(
//                             prefixIcon: Icon(Icons.search),
//                             hintText: "Cari history...",
//                             border: OutlineInputBorder(),
//                           ),
//                           onChanged:
//                               (value) =>
//                                   setState(() => _searchQueryHistory = value),
//                         ),
//                       ),
//                       Expanded(
//                         child: ListView.builder(
//                           controller: _scrollControllerHistory,
//                           itemCount:
//                               filteredHistory.length +
//                               (historyVm.hasMore ? 1 : 0),
//                           itemBuilder: (context, index) {
//                             if (index < filteredHistory.length) {
//                               final item = filteredHistory[index];
//                               return CardEthicalHistory(item: item);
//                             } else {
//                               return const Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 8.0),
//                                 child: Center(
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                   ),
//                                 ),
//                               );
//                             }
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/view/violation_dialog.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen>
//     with SingleTickerProviderStateMixin {
//   String _searchQuery = "";
//   String _searchQueryHistory = "";
//   int? _konsulenId;
//   late TabController _tabController;
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _konsulenId = appData.read(kKeyKonsulenId);
//     _tabController = TabController(length: 2, vsync: this);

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
//   void dispose() {
//     _tabController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) {
//         final vm = EthicalViolationViewModel();
//         if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
//         return vm;
//       },
//       child: Consumer<EthicalViolationViewModel>(
//         builder: (context, vm, _) {
//           final filteredList =
//               vm.students
//                   .where(
//                     (student) =>
//                         student.nama != null &&
//                         student.nama!.toLowerCase().contains(
//                           _searchQuery.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           return Scaffold(
//             appBar: AppBar(
//               leading: const BackButton(color: Colors.black),
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Ethical Violation',
//                 style: TextStyle(color: Colors.black),
//               ),
//               elevation: 0,
//               centerTitle: true,
//               bottom: TabBar(
//                 controller: _tabController,
//                 tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.black54,
//                 indicatorColor: Colors.blue,
//               ),
//             ),
//             body: TabBarView(
//               controller: _tabController,
//               children: [
//                 // TAB 1: Select PPDS
//                 Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: TextField(
//                         decoration: const InputDecoration(
//                           prefixIcon: Icon(Icons.search),
//                           hintText: "Cari PPDS...",
//                           border: OutlineInputBorder(),
//                         ),
//                         onChanged:
//                             (value) => setState(() => _searchQuery = value),
//                       ),
//                     ),
//                     Expanded(
//                       child: ListView.builder(
//                         controller: _scrollController,
//                         itemCount:
//                             filteredList.length +
//                             (vm.hasMore ? 1 : 0), // show loader if more
//                         itemBuilder: (context, index) {
//                           if (index < filteredList.length) {
//                             final student = filteredList[index];
//                             return CardEthicalViolation(
//                               student: student,
//                               onTap: () {
//                                 showDialog(
//                                   context: context,
//                                   builder:
//                                       (_) => ViolationDialogFinal(
//                                         idMahasiswa: student.id.toString(),
//                                       ),
//                                 );
//                               },
//                             );
//                           } else {
//                             // Loading indicator for pagination
//                             return const Padding(
//                               padding: EdgeInsets.symmetric(vertical: 8.0),
//                               child: Center(child: CircularProgressIndicator()),
//                             );
//                           }
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // TAB 2: History
//                 ChangeNotifierProvider(
//                   create: (_) {
//                     final vm = EthicalHistoryViewModel();
//                     if (_konsulenId != null)
//                       vm.fetchEthicalHistory(_konsulenId!);
//                     return vm;
//                   },
//                   child: Consumer<EthicalHistoryViewModel>(
//                     builder: (context, vm, _) {
//                       final filteredHistory =
//                           vm.histories
//                               .where(
//                                 (item) =>
//                                     item.mahasiswa!.nama != null &&
//                                     item.mahasiswa!.nama!
//                                         .toLowerCase()
//                                         .contains(
//                                           _searchQueryHistory.toLowerCase(),
//                                         ),
//                               )
//                               .toList();

//                       return Column(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: TextField(
//                               decoration: const InputDecoration(
//                                 prefixIcon: Icon(Icons.search),
//                                 hintText: "Cari history...",
//                                 border: OutlineInputBorder(),
//                               ),
//                               onChanged:
//                                   (value) => setState(
//                                     () => _searchQueryHistory = value,
//                                   ),
//                             ),
//                           ),
//                           Expanded(
//                             child:
//                                 vm.isLoading && vm.histories.isEmpty
//                                     ? const Center(
//                                       child: CircularProgressIndicator(),
//                                     )
//                                     : filteredHistory.isEmpty
//                                     ? const Center(
//                                       child: Text("No history found"),
//                                     )
//                                     : ListView.builder(
//                                       itemCount: filteredHistory.length,
//                                       itemBuilder: (context, index) {
//                                         final item = filteredHistory[index];
//                                         return CardEthicalHistory(item: item);
//                                       },
//                                     ),
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/view/violation_dialog.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen>
//     with SingleTickerProviderStateMixin {
//   String _searchQuery = "";
//   int? _konsulenId;
//   late TabController _tabController;
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _konsulenId = appData.read(kKeyKonsulenId);
//     _tabController = TabController(length: 2, vsync: this);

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
//   void dispose() {
//     _tabController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) {
//         final vm = EthicalViolationViewModel();
//         if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
//         return vm;
//       },
//       child: Consumer<EthicalViolationViewModel>(
//         builder: (context, vm, _) {
//           final filteredList =
//               vm.students
//                   .where(
//                     (student) =>
//                         student.nama != null &&
//                         student.nama!.toLowerCase().contains(
//                           _searchQuery.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           return Scaffold(
//             appBar: AppBar(
//               leading: const BackButton(color: Colors.black),
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Ethical Violation',
//                 style: TextStyle(color: Colors.black),
//               ),
//               elevation: 0,
//               centerTitle: true,
//               bottom: TabBar(
//                 controller: _tabController,
//                 tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.black54,
//                 indicatorColor: Colors.blue,
//               ),
//             ),
//             body: TabBarView(
//               controller: _tabController,
//               children: [
//                 // TAB 1: Select PPDS
//                 Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: TextField(
//                         decoration: const InputDecoration(
//                           prefixIcon: Icon(Icons.search),
//                           hintText: "Cari PPDS...",
//                           border: OutlineInputBorder(),
//                         ),
//                         onChanged:
//                             (value) => setState(() => _searchQuery = value),
//                       ),
//                     ),
//                     Expanded(
//                       child: ListView.builder(
//                         controller: _scrollController,
//                         itemCount: filteredList.length,
//                         itemBuilder: (context, index) {
//                           final student = filteredList[index];
//                           return CardEthicalViolation(
//                             student: student,
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder:
//                                     (_) => ViolationDialogFinal(
//                                       idMahasiswa: student.id.toString(),
//                                     ),
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // TAB 2: History
//                 ChangeNotifierProvider(
//                   create: (_) {
//                     final vm = EthicalHistoryViewModel();
//                     if (_konsulenId != null)
//                       vm.fetchEthicalHistory(_konsulenId!);
//                     return vm;
//                   },
//                   child: Consumer<EthicalHistoryViewModel>(
//                     builder: (context, vm, _) {
//                       if (vm.isLoading && vm.histories.isEmpty) {
//                         return const Center(child: CircularProgressIndicator());
//                       }
//                       if (vm.histories.isEmpty) {
//                         return const Center(child: Text("No history found"));
//                       }
//                       return ListView.builder(
//                         itemCount: vm.histories.length,
//                         itemBuilder: (context, index) {
//                           final item = vm.histories[index];
//                           return CardEthicalHistory(item: item);
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   late EthicalViolationViewModel _violationVM;
//   late EthicalHistoryViewModel _historyVM;

//   final ScrollController _scrollController = ScrollController();
//   final TextEditingController _noteController = TextEditingController();
//   String _searchQuery = "";

//   // Audio
//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   bool _isRecording = false;
//   String? _audioPath;

//   // Dialog date
//   DateTime selectedDate = DateTime.now();

//   int? _konsulenId;

//   @override
//   void initState() {
//     super.initState();

//     _konsulenId = appData.read(kKeyKonsulenId);
//     _tabController = TabController(length: 2, vsync: this);

//     // init providers
//     _violationVM = EthicalViolationViewModel();
//     if (_konsulenId != null) _violationVM.fetchEthicalViolation(_konsulenId!);

//     _historyVM = EthicalHistoryViewModel();
//     if (_konsulenId != null) _historyVM.fetchEthicalHistory(_konsulenId!);

//     // Pagination listener
//     _scrollController.addListener(() {
//       if (_scrollController.position.pixels >=
//           _scrollController.position.maxScrollExtent - 100) {
//         if (_konsulenId != null &&
//             !_violationVM.isLoading &&
//             _violationVM.hasMore) {
//           _violationVM.fetchEthicalViolation(_konsulenId!);
//         }
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _scrollController.dispose();
//     _noteController.dispose();
//     _audioPlayer.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider<EthicalViolationViewModel>.value(
//           value: _violationVM,
//         ),
//         ChangeNotifierProvider<EthicalHistoryViewModel>.value(
//           value: _historyVM,
//         ),
//       ],
//       child: Consumer2<EthicalViolationViewModel, EthicalHistoryViewModel>(
//         builder: (context, vm, hm, _) {
//           final filteredList =
//               vm.students
//                   .where(
//                     (s) =>
//                         s.nama != null &&
//                         s.nama!.toLowerCase().contains(
//                           _searchQuery.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           return Scaffold(
//             appBar: AppBar(
//               leading: const BackButton(color: Colors.black),
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Ethical Violation',
//                 style: TextStyle(color: Colors.black),
//               ),
//               elevation: 0,
//               centerTitle: true,
//               bottom: TabBar(
//                 controller: _tabController,
//                 tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.black54,
//                 indicatorColor: Colors.blue,
//               ),
//             ),
//             body: TabBarView(
//               controller: _tabController,
//               children: [
//                 // Tab 1: Selects PPDS
//                 Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: TextField(
//                         decoration: const InputDecoration(
//                           prefixIcon: Icon(Icons.search),
//                           hintText: "Cari PPDS...",
//                           border: OutlineInputBorder(),
//                         ),
//                         onChanged:
//                             (value) => setState(() => _searchQuery = value),
//                       ),
//                     ),
//                     Expanded(
//                       child: ListView.builder(
//                         controller: _scrollController,
//                         itemCount: filteredList.length,
//                         itemBuilder: (context, index) {
//                           final student = filteredList[index];
//                           return CardEthicalViolation(
//                             student: student,
//                             onTap: () {
//                               _showViolationDialog(
//                                 context,
//                                 idMahasiswa: student.id.toString() ?? "-",
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // Tab 2: History
//                 hm.isLoading && hm.histories.isEmpty
//                     ? const Center(child: CircularProgressIndicator())
//                     : hm.histories.isEmpty
//                     ? const Center(child: Text("No history found"))
//                     : ListView.builder(
//                       itemCount: hm.histories.length,
//                       itemBuilder: (context, index) {
//                         final item = hm.histories[index];
//                         return CardEthicalHistory(item: item);
//                       },
//                     ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   void _showViolationDialog(
//     BuildContext context, {
//     required String idMahasiswa,
//   }) {
//     selectedDate = DateTime.now();
//     _noteController.clear();
//     _audioPath = null;
//     _isRecording = false;

//     showDialog(
//       context: context,
//       builder:
//           (_) => AlertDialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             contentPadding: const EdgeInsets.all(20),
//             content: StatefulBuilder(
//               builder:
//                   (context, setState) => Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       const Text(
//                         'Ethical Violation',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       const SizedBox(height: 20),

//                       // Date picker
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: const Text(
//                           'Select Date',
//                           style: TextStyle(fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       GestureDetector(
//                         onTap: () async {
//                           final picked = await showDatePicker(
//                             context: context,
//                             initialDate: selectedDate,
//                             firstDate: DateTime(2020),
//                             lastDate: DateTime(2030),
//                           );
//                           if (picked != null)
//                             setState(() => selectedDate = picked);
//                         },
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 14,
//                           ),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFEAF5FF),
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   "${selectedDate.day.toString().padLeft(2, '0')}-"
//                                   "${selectedDate.month.toString().padLeft(2, '0')}-"
//                                   "${selectedDate.year}",
//                                   style: const TextStyle(fontSize: 16),
//                                 ),
//                               ),
//                               const Icon(
//                                 Icons.calendar_today_outlined,
//                                 size: 20,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 20),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: const Text(
//                           'Note',
//                           style: TextStyle(fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                       const SizedBox(height: 8),

//                       // Note + Audio
//                       Row(
//                         children: [
//                           Expanded(
//                             child: CustomFormField(
//                               controller: _noteController,
//                               hintText: "Enter your feedback here",
//                               onChanged: (value) {},
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           IconButton(
//                             icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//                             color: Colors.blue,
//                             onPressed: () async {
//                               if (_isRecording) {
//                                 await _stopRecording();
//                                 setState(() => _isRecording = false);
//                               } else {
//                                 await _startRecording();
//                                 setState(() => _isRecording = true);
//                               }
//                             },
//                           ),
//                           IconButton(
//                             icon: const Icon(Icons.play_arrow),
//                             color: Colors.green,
//                             onPressed:
//                                 (!_isRecording && _audioPath != null)
//                                     ? _playAudio
//                                     : null,
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 24),

//                       Row(
//                         children: [
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () => Navigator.pop(context),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.grey.shade400,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               child: const Text("Back"),
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 debugPrint('Date: $selectedDate');
//                                 debugPrint('Note: ${_noteController.text}');
//                                 debugPrint('Audio: $_audioPath');
//                                 Navigator.pop(context);
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF003366),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               child: const Text("Submit"),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//             ),
//           ),
//     );
//   }

//   // Audio functions
//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (!hasPermission) return;

//       final dir = await getTemporaryDirectory();
//       final path =
//           '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';

//       // Hanya path sebagai positional argument
//       await _recorder.start(path as RecordConfig, path: '');

//       setState(() {
//         _isRecording = true;
//         _audioPath = path;
//       });
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       if (path != null && File(path).existsSync()) {
//         setState(() => _audioPath = path);
//       }
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playAudio() async {
//     if (_audioPath == null) return;

//     final file = File(_audioPath!);
//     if (!file.existsSync()) {
//       debugPrint('Audio file not found: $_audioPath');
//       return;
//     }

//     try {
//       await _audioPlayer.setFilePath(_audioPath!);
//       await _audioPlayer.play();
//     } catch (e) {
//       debugPrint('Error playing audio: $e');
//     }
//   }
// }

// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:provider/provider.dart';
// import 'package:record/record.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_history_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_history.dart';
// import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// import 'package:urolog/shared/common_widgets/custom_form_field.dart';
// import 'package:urolog/utils/di.dart';

// class EthicalViolationScreen extends StatefulWidget {
//   const EthicalViolationScreen({super.key});

//   @override
//   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// }

// class _EthicalViolationScreenState extends State<EthicalViolationScreen>
//     with SingleTickerProviderStateMixin {
//   final TextEditingController _noteController = TextEditingController();
//   String _searchQuery = "";
//   int? _konsulenId;
//   late TabController _tabController;
//   final ScrollController _scrollController = ScrollController();

//   DateTime? selectedDate;
//   final AudioRecorder _recorder = AudioRecorder();
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   bool _isRecording = false;
//   String? _audioPath;

//   @override
//   void initState() {
//     super.initState();
//     _konsulenId = appData.read(kKeyKonsulenId);
//     _tabController = TabController(length: 2, vsync: this);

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
//   void dispose() {
//     _tabController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) {
//         final vm = EthicalViolationViewModel();
//         if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
//         return vm;
//       },
//       child: Consumer<EthicalViolationViewModel>(
//         builder: (context, vm, _) {
//           final filteredList =
//               vm.students
//                   .where(
//                     (student) =>
//                         student.nama != null &&
//                         student.nama!.toLowerCase().contains(
//                           _searchQuery.toLowerCase(),
//                         ),
//                   )
//                   .toList();

//           return Scaffold(
//             appBar: AppBar(
//               leading: const BackButton(color: Colors.black),
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Ethical Violation',
//                 style: TextStyle(color: Colors.black),
//               ),
//               elevation: 0,
//               centerTitle: true,
//               bottom: TabBar(
//                 controller: _tabController,
//                 tabs: const [Tab(text: 'Selects PPDS'), Tab(text: 'History')],
//                 labelColor: Colors.black,
//                 unselectedLabelColor: Colors.black54,
//                 indicatorColor: Colors.blue,
//               ),
//             ),
//             body: TabBarView(
//               controller: _tabController,
//               children: [
//                 // TAB 1: Selects PPDS
//                 Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: TextField(
//                         decoration: const InputDecoration(
//                           prefixIcon: Icon(Icons.search),
//                           hintText: "Cari PPDS...",
//                           border: OutlineInputBorder(),
//                         ),
//                         onChanged:
//                             (value) => setState(() => _searchQuery = value),
//                       ),
//                     ),
//                     Expanded(
//                       child: ListView.builder(
//                         controller: _scrollController,
//                         itemCount: filteredList.length,
//                         itemBuilder: (context, index) {
//                           final student = filteredList[index];
//                           return CardEthicalViolation(
//                             student: student,
//                             onTap: () {
//                               _showViolationDialog(
//                                 context,
//                                 idMahasiswa: student.id.toString() ?? "-",
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // TAB 2: History
//                 ChangeNotifierProvider(
//                   create: (_) {
//                     final vm = EthicalHistoryViewModel();
//                     if (_konsulenId != null) {
//                       vm.fetchEthicalHistory(_konsulenId!);
//                     }
//                     return vm;
//                   },
//                   child: Consumer<EthicalHistoryViewModel>(
//                     builder: (context, vm, _) {
//                       if (vm.isLoading && vm.histories.isEmpty) {
//                         return const Center(child: CircularProgressIndicator());
//                       }

//                       if (vm.histories.isEmpty) {
//                         return const Center(child: Text("No history found"));
//                       }

//                       return ListView.builder(
//                         itemCount: vm.histories.length,
//                         itemBuilder: (context, index) {
//                           final item = vm.histories[index];
//                           return CardEthicalHistory(item: item);
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   _showViolationDialog(BuildContext context, {required String idMahasiswa}) {
//     selectedDate = DateTime.now();
//     _noteController.text = '';

//     showDialog(
//       context: context,
//       builder:
//           (_) => AlertDialog(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             contentPadding: EdgeInsets.all(20),
//             content: StatefulBuilder(
//               builder:
//                   (context, setState) => Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         'Ethical Violation',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text(
//                           'Select Date',
//                           style: TextStyle(fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       GestureDetector(
//                         onTap: () async {
//                           final picked = await showDatePicker(
//                             context: context,
//                             initialDate: selectedDate!,
//                             firstDate: DateTime(2020),
//                             lastDate: DateTime(2030),
//                           );
//                           if (picked != null) {
//                             setState(() => selectedDate = picked);
//                           }
//                         },
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 14,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Color(0xFFEAF5FF),
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: Text(
//                                   "${selectedDate!.day.toString().padLeft(2, '0')}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.year}",
//                                   style: TextStyle(fontSize: 16),
//                                 ),
//                               ),
//                               Icon(Icons.calendar_today_outlined, size: 20),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 20),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text(
//                           'Note',
//                           style: TextStyle(fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: CustomFormField(
//                               hintText: "Enter your feedback here",
//                               onChanged: (value) {
//                                 // Handle feedback input
//                               },
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           IconButton(
//                             icon: Icon(_isRecording ? Icons.stop : Icons.mic),
//                             color: Colors.blue,
//                             onPressed: () {
//                               if (_isRecording) {
//                                 // Use parent setState to update icon
//                                 setState(() {
//                                   _isRecording = false;
//                                   _stopRecording();
//                                 });
//                               } else {
//                                 setState(() {
//                                   _isRecording = true;
//                                   _startRecording();
//                                 });
//                               }
//                             },
//                           ),
//                           IconButton(
//                             icon: Icon(Icons.play_arrow),
//                             color: Colors.green,
//                             onPressed: _audioPath != null ? _playAudio : null,
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 24),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 // _speech.stop();
//                                 Navigator.of(context).pop();
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.grey.shade400,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               child: Text("Back"),
//                             ),
//                           ),
//                           SizedBox(width: 16),
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 print('Date: $selectedDate');
//                                 print('Note: ${_noteController.text}');
//                                 // _speech.stop();
//                                 Navigator.pop(context);
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Color(0xFF003366),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               child: Text("Submit"),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//             ),
//           ),
//     );
//   }

//   Future<void> _stopRecording() async {
//     try {
//       final path = await _recorder.stop();
//       setState(() {
//         _isRecording = false;
//         if (path != null) _audioPath = path;
//       });
//     } catch (e) {
//       debugPrint('Error stopping recording: $e');
//     }
//   }

//   Future<void> _playAudio() async {
//     if (_audioPath != null && File(_audioPath!).existsSync()) {
//       try {
//         await _audioPlayer.setFilePath(_audioPath!);
//         await _audioPlayer.play();
//       } catch (e) {
//         print('Error playing audio: $e');
//       }
//     }
//   }

//   Future<void> _startRecording() async {
//     try {
//       final hasPermission = await _recorder.hasPermission();
//       if (hasPermission) {
//         final dir = await getTemporaryDirectory();
//         final path =
//             '${dir.path}/feedback_${DateTime.now().millisecondsSinceEpoch}.m4a';
//         await _recorder.start(
//           const RecordConfig(
//             encoder: AudioEncoder.aacLc,
//             bitRate: 128000,
//             sampleRate: 44100,
//           ),
//           path: path,
//         );
//         setState(() {
//           _isRecording = true;
//           _audioPath = path;
//         });
//       }
//     } catch (e) {
//       debugPrint('Error starting recording: $e');
//     }
//   }
// }

// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:urolog/app/constants/app_constants.dart';
// // import 'package:urolog/features/konsulen/ethical_violation/presentation/viewModel/ethical_violation_viewmodel.dart';
// // import 'package:urolog/features/konsulen/ethical_violation/presentation/widgets/card_ethical_violation.dart';
// // import 'package:urolog/utils/di.dart';

// // class EthicalViolationScreen extends StatefulWidget {
// //   const EthicalViolationScreen({super.key});

// //   @override
// //   State<EthicalViolationScreen> createState() => _EthicalViolationScreenState();
// // }

// // class _EthicalViolationScreenState extends State<EthicalViolationScreen> {
// //   String _searchQuery = "";
// //   int? _konsulenId;
// //   final ScrollController _scrollController = ScrollController();

// //   @override
// //   void initState() {
// //     super.initState();
// //     _konsulenId = appData.read(kKeyKonsulenId);

// //     _scrollController.addListener(() {
// //       if (_scrollController.position.pixels >=
// //           _scrollController.position.maxScrollExtent - 100) {
// //         if (_konsulenId != null) {
// //           final vm = context.read<EthicalViolationViewModel>();
// //           if (!vm.isLoading && vm.hasMore) {
// //             vm.fetchEthicalViolation(_konsulenId!);
// //           }
// //         }
// //       }
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return ChangeNotifierProvider(
// //       create: (_) {
// //         final vm = EthicalViolationViewModel();
// //         if (_konsulenId != null) vm.fetchEthicalViolation(_konsulenId!);
// //         return vm;
// //       },
// //       child: Scaffold(
// //         appBar: AppBar(title: const Text("Ethical Violation - PPDS")),
// //         body: Consumer<EthicalViolationViewModel>(
// //           builder: (context, vm, _) {
// //             if (vm.isLoading && vm.students.isEmpty) {
// //               return const Center(child: CircularProgressIndicator());
// //             }

// //             final filteredList =
// //                 vm.students
// //                     .where(
// //                       (student) => student.nama!.toLowerCase().contains(
// //                         _searchQuery.toLowerCase(),
// //                       ),
// //                     )
// //                     .toList();

// //             return Column(
// //               children: [
// //                 Padding(
// //                   padding: const EdgeInsets.all(8.0),
// //                   child: TextField(
// //                     decoration: const InputDecoration(
// //                       prefixIcon: Icon(Icons.search),
// //                       hintText: "Cari PPDS...",
// //                       border: OutlineInputBorder(),
// //                     ),
// //                     onChanged: (value) => setState(() => _searchQuery = value),
// //                   ),
// //                 ),
// //                 Expanded(
// //                   child: ListView.builder(
// //                     controller: _scrollController,
// //                     itemCount: filteredList.length + (vm.hasMore ? 1 : 0),
// //                     itemBuilder: (context, index) {
// //                       if (index >= filteredList.length) {
// //                         return const Padding(
// //                           padding: EdgeInsets.all(16.0),
// //                           child: Center(child: CircularProgressIndicator()),
// //                         );
// //                       }

// //                       final student = filteredList[index];
// //                       return CardEthicalViolation(
// //                         student: student,
// //                         onTap: () => debugPrint("Selected ${student.nama}"),
// //                       );
// //                     },
// //                   ),
// //                 ),
// //               ],
// //             );
// //           },
// //         ),
// //       ),
// //     );
// //   }
// // }
