import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';

class CardEthicalHistory extends StatelessWidget {
  final EthicalHistoryItem item;

  const CardEthicalHistory({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final avatarUrl = item.mahasiswa?.avatar;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Stack(
        children: [
          // Background image
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/bg_list_data_blue.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: 90, // bisa diatur agar sesuai konten
            ),
          ),

          // Content
          ListTile(
            leading: CircleAvatar(
              radius: 20,
              backgroundImage:
                  (avatarUrl != null && avatarUrl.isNotEmpty)
                      ? NetworkImage(avatarUrl)
                      : const AssetImage(
                            "assets/images/default_avatar_icon.png",
                          )
                          as ImageProvider,
              onBackgroundImageError: (_, __) {
                debugPrint("⚠️ Gagal load avatar, fallback ke default");
              },
            ),
            title: Text(
              item.mahasiswa?.nama ?? "-",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.black, // biar kontras
              ),
            ),
            subtitle: Text(
              item.notes ?? "-",
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
            trailing: Text(
              item.recordDate ?? "",
              style: const TextStyle(fontSize: 12, color: Colors.black),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
          ),
        ],
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_history_response.dart';

// class CardEthicalHistory extends StatelessWidget {
//   final EthicalHistoryItem item;

//   const CardEthicalHistory({super.key, required this.item});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
      
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundImage:
//               item.mahasiswa?.avatar != null
//                   ? NetworkImage(item.mahasiswa!.avatar!)
//                   : const AssetImage("assets/images/default_avatar_icon.png")
//                       as ImageProvider,
//           child:
//               item.mahasiswa?.avatar == null ? const Icon(Icons.person) : null,
//         ),
//         title: Text(item.mahasiswa?.nama ?? "-"),
//         subtitle: Text(item.notes ?? "-"),
//         trailing: Text(item.recordDate ?? ""),
//       ),
//     );
//   }
// }
