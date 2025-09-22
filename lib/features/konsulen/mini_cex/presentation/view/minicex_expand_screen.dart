// // lib/features/konsulen/minicex/presentation/minicex_screen.dart

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/mini_cex/data/repositories/minicex_konsulen_rx.dart';
// import 'package:urolog/features/konsulen/mini_cex/data/repositories/minicex_expand_konsulen_rx.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/minicex_konsulen_response_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/mini_cex_response_expand_minicex.dart';

// class MiniCexScreen extends StatefulWidget {
//   const MiniCexScreen({super.key});

//   @override
//   State<MiniCexScreen> createState() => _MiniCexScreenState();
// }

// class _MiniCexScreenState extends State<MiniCexScreen> {
//   late MiniCexKonsulenRx _rxList; // list utama
//   late MiniCexExpandKonsulenRx _rxExpand; // expand detail

//   @override
//   void initState() {
//     super.initState();
//     // init list utama
//     _rxList = MiniCexKonsulenRx(); // default sudah seeded & ready
//     _loadListData();

//     // init expand detail
//     _rxExpand = MiniCexExpandKonsulenRx(); // default seeded & ready
//   }

//   Future<void> _loadListData() async {
//     await _rxList.fetchMiniCex();
//   }

//   void _loadDetail(int id) {
//     _rxExpand.fetchMiniCexExpand();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Mini Cex")),
//       body: StreamBuilder<MiniCexKonsulenResponseModel>(
//         stream: _rxList.getFileData,
//         builder: (context, snapshot) {
//           if (!snapshot.hasData || snapshot.data!.data.isEmpty) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final list = snapshot.data!.data;

//           return ListView.builder(
//             itemCount: list.length,
//             itemBuilder: (context, index) {
//               final mahasiswa = list[index];

//               return ExpansionTile(
//                 leading: CircleAvatar(backgroundImage: NetworkImage("" ?? "")),
//                 title: Text(mahasiswa.name ?? "-"),
//                 subtitle: Text(mahasiswa.name ?? "-"),
//                 children: [
//                   StreamBuilder<MiniCexResponseExpandMiniCex>(
//                     stream: _rxExpand.getFileData,
//                     builder: (context, expandSnapshot) {
//                       if (!expandSnapshot.hasData ||
//                           expandSnapshot.data!.data.isEmpty) {
//                         return TextButton(
//                           onPressed: () => _loadDetail(mahasiswa.id),
//                           child: const Text("Lihat detail"),
//                         );
//                       }

//                       final expandData = expandSnapshot.data!.data;

//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children:
//                             expandData.map((e) {
//                               final ujianList = e.ujian ?? [];
//                               final penilaianList = e.penilaianEtika ?? [];

//                               return ExpansionTile(
//                                 title: Text(e.nama ?? "-"),
//                                 subtitle: Text(
//                                   "Ujian: ${ujianList.length} items",
//                                 ),
//                                 children: [
//                                   ...ujianList.map((ujian) {
//                                     return ExpansionTile(
//                                       title: Text(ujian.namaKonsulen ?? "-"),
//                                       subtitle: Text(
//                                         "Status: ${ujian.status?.name ?? "-"}",
//                                       ),
//                                       children: [
//                                         ...penilaianList.map((penilaian) {
//                                           return ListTile(
//                                             title: Text(
//                                               "Notes: ${penilaian.notes ?? "-"}",
//                                             ),
//                                             subtitle: Text(
//                                               "Feedback: ${penilaian.feedback ?? "-"}",
//                                             ),
//                                           );
//                                         }).toList(),
//                                       ],
//                                     );
//                                   }).toList(),
//                                 ],
//                               );
//                             }).toList(),
//                       );
//                     },
//                   ),
//                 ],
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
