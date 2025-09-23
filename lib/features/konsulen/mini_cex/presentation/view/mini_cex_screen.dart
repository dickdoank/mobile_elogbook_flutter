import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_expand_satu.dart';
import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view_model/minicex_konsulen_view_model.dart';
import 'package:urolog/shared/widgets/CardListViewMainCustomeDic.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

class MiniCexScreen extends StatefulWidget {
  const MiniCexScreen({super.key});

  @override
  State<MiniCexScreen> createState() => _MiniCexScreenState();
}

class _MiniCexScreenState extends State<MiniCexScreen> {
  String? _konsulenId;
  int? _expandedCardIndex;
  int? _expandedExpandSatuIndex;

  @override
  void initState() {
    super.initState();
    // Ambil konsulenId dari local storage (hasil login)
    final konsulenRaw = appData.read(kKeyKonsulenId);

    if (konsulenRaw != null) {
      _konsulenId = konsulenRaw.toString();
      log("⚠️ konsulenId NULL - kemungkinan login bukan sebagai konsulen");
    } else {
      log("✅ konsulenId berhasil ditemukan: $_konsulenId");
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MiniCekKonsulenViewModel()..fetchMiniCekKonsulen(),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Mini CEX'),
        body: Consumer<MiniCekKonsulenViewModel>(
          builder: (context, vm, _) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.response == null || vm.response!.data.isEmpty) {
              return const Center(child: Text("No data available"));
            }

            final list = vm.response!.data;

            return ListView.separated(
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 0),
              itemBuilder: (context, index) {
                final item = list[index];

                final cardItem = CardListItem(
                  id: item.id,
                  title: item.name,
                  subtitle: item.desc,
                  status: item.name.toLowerCase(),
                  raw: item,
                );

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      CardListViewMainCustomeDic(
                        items: [cardItem],
                        onItemTap: (tappedItem) {
                          debugPrint("Card clicked ID: ${tappedItem.id}");
                          setState(() {
                            _expandedCardIndex =
                                _expandedCardIndex == index ? null : index;
                            _expandedExpandSatuIndex = null;
                          });
                        },
                        cardColorBuilder: (item) {
                          switch (item.status) {
                            case "actice mini cex":
                              return const Color(0xFFFFF1C7);
                            case "completed mini cex":
                              return const Color(0xFFBCDDFF);
                            case "rejected mini cex":
                              return const Color(0xFFE3E5E7);
                            default:
                              return Colors.white;
                          }
                        },
                      ),

                      /// Expand 1
                      if (_expandedCardIndex == index && _konsulenId != null)
                        MiniCexExpandSatu(
                          cardID: item.id.toString(),
                          konsulenId: _konsulenId!,
                          statusCard: item.name.toLowerCase(),
                          onExpandSatuTap: (expandIndex) {
                            setState(() {
                              _expandedExpandSatuIndex =
                                  _expandedExpandSatuIndex == expandIndex
                                      ? null
                                      : expandIndex;
                            });
                          },
                          expandedIndex: _expandedExpandSatuIndex,
                        ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/app/constants/app_constants.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_expand_satu.dart';
// import 'package:urolog/features/konsulen/mini_cex/view_model/minicex_konsulen_view_model.dart';
// import 'package:urolog/shared/widgets/CardListViewMainCustomeDic.dart';
// import 'package:urolog/shared/widgets/custom_app_bar.dart';
// import 'package:urolog/utils/di.dart';
// import 'mini_cex_expand_dua.dart';

// class MiniCexScreen extends StatefulWidget {
//   const MiniCexScreen({super.key});

//   @override
//   State<MiniCexScreen> createState() => _MiniCexScreenState();
// }

// class _MiniCexScreenState extends State<MiniCexScreen> {
//   String? _konsulenId;
//   int? _expandedCardIndex;
//   int? _expandedExpandSatuIndex;

//   @override
//   void initState() {
//     super.initState();
//     // Ambil konsulenId dari local storage (hasil login)
//     _konsulenId = appData.read(kKeyKonsulenId);

//     if (_konsulenId == null) {
//       log("⚠️ konsulenId NULL - kemungkinan login bukan sebagai konsulen");
//     } else {
//       log("✅ konsulenId berhasil ditemukan: $_konsulenId");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => MiniCekKonsulenViewModel()..fetchMiniCekKonsulen(),
//       child: Scaffold(
//         appBar: const CustomAppBar(title: 'Mini CEX'),
//         body: Consumer<MiniCekKonsulenViewModel>(
//           builder: (context, vm, _) {
//             if (vm.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }
//             if (vm.response == null || vm.response!.data.isEmpty) {
//               return const Center(child: Text("No data available"));
//             }

//             final list = vm.response!.data;

//             return ListView.separated(
//               itemCount: list.length,
//               separatorBuilder: (_, __) => const SizedBox(height: 0),
//               itemBuilder: (context, index) {
//                 final item = list[index];

//                 final cardItem = CardListItem(
//                   id: item.id,
//                   title: item.name,
//                   subtitle: item.desc,
//                   status: item.name.toLowerCase(),
//                   raw: item,
//                 );

//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       CardListViewMainCustomeDic(
//                         items: [cardItem],
//                         onItemTap: (tappedItem) {
//                           setState(() {
//                             _expandedCardIndex =
//                                 _expandedCardIndex == index ? null : index;
//                             _expandedExpandSatuIndex = null;
//                           });
//                           debugPrint("Card clicked ID: ${tappedItem.id}");
//                         },
//                         cardColorBuilder: (item) {
//                           switch (item.status) {
//                             case "actice mini cex":
//                               return const Color(0xFFFFF1C7);
//                             case "completed mini cex":
//                               return const Color(0xFFBCDDFF);
//                             case "rejected mini cex":
//                               return const Color(0xFFE3E5E7);
//                             default:
//                               return Colors.white;
//                           }
//                         },
//                       ),

//                       // Expand 1
//                       if (_expandedCardIndex == index && _konsulenId != null)
//                         MiniCexExpandSatu(
//                           cardID: item.id.toString(),
//                           konsulenId: _konsulenId!,
//                           onExpandSatuTap: (expandIndex) {
//                             setState(() {
//                               _expandedExpandSatuIndex =
//                                   _expandedExpandSatuIndex == expandIndex
//                                       ? null
//                                       : expandIndex;
//                             });
//                           },
//                           expandedIndex: _expandedExpandSatuIndex,
//                         ),
//                     ],
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/view_model/minicex_konsulen_view_model.dart';
// import 'package:urolog/shared/widgets/CardListViewMainCustomeDic.dart';
// import 'package:urolog/shared/widgets/custom_app_bar.dart';

// class MiniCexScreen extends StatefulWidget {
//   const MiniCexScreen({super.key});

//   @override
//   State<MiniCexScreen> createState() => _MiniCexScreenState();
// }

// class _MiniCexScreenState extends State<MiniCexScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => MiniCekKonsulenViewModel()..fetchMiniCekKonsulen(),
//       child: Scaffold(
//         appBar: const CustomAppBar(title: 'Mini CEX'),
//         body: Consumer<MiniCekKonsulenViewModel>(
//           builder: (context, vm, _) {
//             if (vm.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             }
//             if (vm.response == null || vm.response!.data.isEmpty) {
//               return const Center(child: Text("No data available"));
//             }

//             final list = vm.response!.data;

//             return ListView.separated(
//               // padding: const EdgeInsets.only(right: 8, left: 8, top: 2),
//               itemCount: list.length,
//               separatorBuilder: (_, __) => const SizedBox(height: 0),
//               itemBuilder: (context, index) {
//                 final item = list[index];

//                 final cardItem = CardListItem(
//                   id: item.id,
//                   title: item.name,
//                   subtitle: item.desc,
//                   status: item.name.toLowerCase(),
//                   raw: item,
//                 );

//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: CardListViewMainCustomeDic(
//                     items: [cardItem],
//                     onItemTap: (tappedItem) {
//                       // Cetak ID dari card yang diklik
//                       debugPrint("Card clicked ID: ${tappedItem.id}");
//                     },
//                     cardColorBuilder: (item) {
//                       switch (item.status) {
//                         case "actice mini cex":
//                           return const Color(0xFFFFF1C7);
//                         case "completed mini cex":
//                           return const Color(0xFFBCDDFF);
//                         case "rejected mini cex":
//                           return const Color(0xFFE3E5E7);
//                         default:
//                           return Colors.white;
//                       }
//                     },
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
