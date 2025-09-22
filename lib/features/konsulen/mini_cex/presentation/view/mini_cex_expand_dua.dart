import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/detail_mini_cek_assessment_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/presentation/view/filled_approve_mini_cex_screen.dart';
import 'package:urolog/features/konsulen/mini_cex/view_model/minicex_detail_konsulen_view_model.dart';
// import halaman detail

class MiniCexExpandDua extends StatelessWidget {
  final UjianData ujian;
  final String statusCard;

  const MiniCexExpandDua({
    super.key,
    required this.ujian,
    required this.statusCard,
  });

  String _getStatusName(String? statusCard) {
    switch (statusCard?.toLowerCase()) {
      case 'completed mini cex':
        return "Completed";
      case 'rejected mini cex':
        return "Rejected";
      case 'actice mini cex':
        return "Pending";
      default:
        return "Unknown";
    }
  }

  IconData _getStatusIcon(String? statusCard) {
    switch (statusCard?.toLowerCase()) {
      case 'completed mini cex':
        return Icons.check_circle;
      case 'rejected mini cex':
        return Icons.cancel;
      case 'actice mini cex':
      default:
        return Icons.access_time;
    }
  }

  Color _getStatusColor(String? statusCard) {
    switch (statusCard?.toLowerCase()) {
      case 'completed mini cex':
        return Colors.green;
      case 'rejected mini cex':
        return Colors.red;
      case 'actice mini cex':
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tanggal =
        ujian.tanggalWaktuDiajukan != null
            ? "${ujian.tanggalWaktuDiajukan!.day.toString().padLeft(2, '0')}-"
                "${ujian.tanggalWaktuDiajukan!.month.toString().padLeft(2, '0')}-"
                "${ujian.tanggalWaktuDiajukan!.year} "
                "${ujian.tanggalWaktuDiajukan!.hour.toString().padLeft(2, '0')}:"
                "${ujian.tanggalWaktuDiajukan!.minute.toString().padLeft(2, '0')}"
            : "Tanggal tidak tersedia";

    final statusName = _getStatusName(statusCard);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (_) => DetailMiniCekAssessmentScreen(
                  ujianId: ujian.id.toString(), // <- bawa ID ujian
                  slugID: ujian.id.toString(),
                  ujian: UjianData(),
                  statusCard: statusCard,
                  //     ),
                ),
            // builder:
            //     (_) => DetailMiniCekAssessmentScreen(
            //       ujianId: ujian.id.toString(), // <- bawa ID ujian
            //       slugID: ujian.id.toString(),
            //       // ujian: UjianData(),
            //       statusCard: statusCard,
            //     ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian kiri
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tanggal,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ujian.namaUjian ?? 'Tidak ada nama ujian',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ujian.namaKonsulen ?? 'Konsulen tidak tersedia',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              // Bagian kanan
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                decoration: BoxDecoration(
                  color: _getStatusColor(statusCard).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Icon(
                      _getStatusIcon(statusCard),
                      color: _getStatusColor(statusCard),
                      size: 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusName,
                      style: TextStyle(
                        fontSize: 12,
                        color: _getStatusColor(statusCard),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/mini_cex/model/expand_satu/mini_cex_expand_satu_response_model.dart';

// class MiniCexExpandDua extends StatelessWidget {
//   final UjianData ujian;
//   final String statusCard;

//   const MiniCexExpandDua({
//     super.key,
//     required this.ujian,
//     required this.statusCard,
//   });

//   /// Hanya untuk mengubah teks status yang ditampilkan
//   String _getStatusName(String? statusCard) {
//     switch (statusCard?.toLowerCase()) {
//       case 'completed mini cex':
//         return "Completed";
//       case 'rejected mini cex':
//         return "Rejected";
//       case 'actice mini cex':
//         return "Pending";
//       default:
//         return "Unknown";
//     }
//   }

//   /// Tetap pakai statusCard mentah untuk icon
//   IconData _getStatusIcon(String? statusCard) {
//     switch (statusCard?.toLowerCase()) {
//       case 'completed mini cex':
//         return Icons.check_circle;
//       case 'rejected mini cex':
//         return Icons.cancel;
//       case 'actice mini cex':
//       default:
//         return Icons.access_time;
//     }
//   }

//   /// Tetap pakai statusCard mentah untuk warna
//   Color _getStatusColor(String? statusCard) {
//     switch (statusCard?.toLowerCase()) {
//       case 'completed mini cex':
//         return Colors.green;
//       case 'rejected mini cex':
//         return Colors.red;
//       case 'actice mini cex':
//       default:
//         return Colors.orange;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final tanggal =
//         ujian.tanggalWaktuDiajukan != null
//             ? "${ujian.tanggalWaktuDiajukan!.day.toString().padLeft(2, '0')}-"
//                 "${ujian.tanggalWaktuDiajukan!.month.toString().padLeft(2, '0')}-"
//                 "${ujian.tanggalWaktuDiajukan!.year} "
//                 "${ujian.tanggalWaktuDiajukan!.hour.toString().padLeft(2, '0')}:"
//                 "${ujian.tanggalWaktuDiajukan!.minute.toString().padLeft(2, '0')}"
//             : "Tanggal tidak tersedia";

//     final statusName = _getStatusName(statusCard);

//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Bagian kiri
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     tanggal,
//                     style: const TextStyle(fontSize: 12, color: Colors.grey),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     ujian.namaUjian ?? 'Tidak ada nama ujian',
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     ujian.namaKonsulen ?? 'Konsulen tidak tersedia',
//                     style: const TextStyle(fontSize: 14, color: Colors.black87),
//                   ),
//                 ],
//               ),
//             ),

//             // Bagian kanan
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
//               decoration: BoxDecoration(
//                 color: _getStatusColor(statusCard).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 children: [
//                   Icon(
//                     _getStatusIcon(statusCard),
//                     color: _getStatusColor(statusCard),
//                     size: 24,
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     statusName,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: _getStatusColor(statusCard),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
