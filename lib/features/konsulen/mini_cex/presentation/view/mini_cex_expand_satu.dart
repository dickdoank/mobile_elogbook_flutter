import 'package:flutter/material.dart';
import 'package:rxdart/subjects.dart';
import 'package:urolog/features/konsulen/mini_cex/data/repositories/mini_cex_expand_satu_rx.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_request_model.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_expand_dua.dart';

class MiniCexExpandSatu extends StatefulWidget {
  final String cardID;
  final String konsulenId;
  final String statusCard;
  final Function(int index) onExpandSatuTap;
  final int? expandedIndex;

  const MiniCexExpandSatu({
    super.key,
    required this.cardID,
    required this.statusCard,
    required this.konsulenId,
    required this.onExpandSatuTap,
    this.expandedIndex,
  });

  @override
  State<MiniCexExpandSatu> createState() => _MiniCexExpandSatuWidgetState();
}

class _MiniCexExpandSatuWidgetState extends State<MiniCexExpandSatu> {
  late MiniCexExpandSatuRx rx;
  MiniCexExpandSatuResponseModel? data;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    rx = MiniCexExpandSatuRx(
      empty: MiniCexExpandSatuResponseModel(
        status: 0,
        statusMessage: '',
        dataCount: 0,
        data: [],
      ),
      dataFetcher: BehaviorSubject(),
    );
    fetchData();
  }

  Future<void> fetchData() async {
    final resp = await rx.call(
      request: MiniCexExpandSatuRequestModel(
        cardID: widget.cardID,
        konsulenId: widget.konsulenId,
      ),
    );
    setState(() {
      data = resp;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (data == null || data!.data!.isEmpty) {
      return const Center(child: Text("No Expand 1 Data"));
    }

    final list = data!.data;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list!.length,
      itemBuilder: (context, index) {
        final item = list[index];
        final isExpanded = widget.expandedIndex == index;

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          elevation: 2,
          color: () {
            switch (widget.statusCard) {
              case "actice mini cex":
                return const Color(0xFFFFF1C7);
              case "completed mini cex":
                return const Color(0xFFBCDDFF);
              case "rejected mini cex":
                return const Color(0xFFE3E5E7);
              default:
                return Colors.white;
            }
          }(),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => widget.onExpandSatuTap(index),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      /// Foto Profil
                      CircleAvatar(
                        radius: 24,
                        backgroundImage:
                            (item.avatar != null && item.avatar!.isNotEmpty)
                                ? NetworkImage(item.avatar!)
                                : const AssetImage(
                                      "assets/images/default_avatar_icon.png",
                                    )
                                    as ImageProvider,
                      ),
                      const SizedBox(width: 12),

                      /// Informasi Mahasiswa
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.nama ?? "-",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text("Angkatan ${item.tahunAngkatan ?? "-"}"),
                            Text(item.jurusan ?? "Program Studi"),
                            Text(
                              item.universitas ?? "Universitas",
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      /// Icon expand/collapse
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),

                  /// Expand Content
                  if (isExpanded) ...[
                    const SizedBox(height: 12),
                    Column(
                      children:
                          item.ujian!
                              .map(
                                (ujian) => MiniCexExpandDua(
                                  ujian: ujian,
                                  statusCard: widget.statusCard,
                                ),
                              )
                              .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:rxdart/subjects.dart';
// import 'package:urolog/features/konsulen/mini_cex/data/repositories/mini_cex_expand_satu_rx.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_request_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
// import 'package:urolog/features/konsulen/mini_cex/presentation/view/mini_cex_expand_dua.dart';

// class MiniCexExpandSatu extends StatefulWidget {
//   final String cardID;
//   final String konsulenId;
//   final Function(int index) onExpandSatuTap;
//   final int? expandedIndex;
  

//   const MiniCexExpandSatu({
//     super.key,
//     required this.cardID,
//     required this.konsulenId,
//     required this.onExpandSatuTap,
//     this.expandedIndex,
//   });

//   @override
//   State<MiniCexExpandSatu> createState() => _MiniCexExpandSatuWidgetState();
// }

// class _MiniCexExpandSatuWidgetState extends State<MiniCexExpandSatu> {
//   late MiniCexExpandSatuRx rx;
//   MiniCexExpandSatuResponseModel? data;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     rx = MiniCexExpandSatuRx(
//       empty: MiniCexExpandSatuResponseModel(
//         status: 0,
//         statusMessage: '',
//         dataCount: 0,
//         data: [],
//       ),
//       dataFetcher: BehaviorSubject(),
//     );
//     fetchData();
//   }

//   Future<void> fetchData() async {
//     final resp = await rx.call(
//       request: MiniCexExpandSatuRequestModel(
//         cardID: widget.cardID,
//         konsulenId: widget.konsulenId,
//       ),
//     );
//     setState(() {
//       data = resp;
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) return const CircularProgressIndicator();
//     if (data == null || data!.data.isEmpty)
//       return const Text("No Expand 1 Data");

//     final list = data!.data;

//     return ListView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: list.length,
//       itemBuilder: (context, index) {
//         final item = list[index];
//         final isExpanded = widget.expandedIndex == index;

//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ListTile(
//               title: Text(item.nama),
//               trailing: Icon(
//                 isExpanded
//                     ? Icons.keyboard_arrow_up
//                     : Icons.keyboard_arrow_down,
//               ),
//               onTap: () => widget.onExpandSatuTap(index),
//             ),
//             if (isExpanded)
//               Column(
//                 children:
//                     item.ujian.map((ujian) {
//                       return MiniCexExpandDua(ujian: ujian);
//                     }).toList(),
//               ),
//           ],
//         );
//       },
//     );
//   }
// }
