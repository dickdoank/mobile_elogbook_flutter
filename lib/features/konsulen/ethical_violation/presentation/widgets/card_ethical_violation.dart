import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';

class CardEthicalViolation extends StatelessWidget {
  final EthicalViolationStudent student;
  final VoidCallback onTap;

  const CardEthicalViolation({
    super.key,
    required this.student,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                height: 90, // bisa disesuaikan
              ),
            ),

            // Content ListTile
            ListTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey.shade300,
                child: ClipOval(
                  child:
                      student.avatar != null
                          ? Image.network(
                            student.avatar!,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.person, size: 18);
                            },
                          )
                          : const Icon(Icons.person, size: 18),
                ),
              ),
              title: Text(
                student.nama ?? "-",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black, // biar kontras dengan background
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jurusan: ${student.jurusan ?? "-"}',
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                  Text(
                    'Year of Entry: ${student.tahunAngkatan ?? "-"}',
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ],
              ),
              trailing: const Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
                size: 20,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:urolog/features/konsulen/ethical_violation/model/ethical_violation_response.dart';

// class CardEthicalViolation extends StatelessWidget {
//   final EthicalViolationStudent student;
//   final VoidCallback onTap;

//   const CardEthicalViolation({
//     super.key,
//     required this.student,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: const Color(0xFFCCE5FF),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: ListTile(
//           leading: CircleAvatar(
//             radius: 25,
//             backgroundColor: Colors.grey.shade300,
//             child: ClipOval(
//               child:
//                   student.avatar != null
//                       ? Image.network(
//                         student.avatar!,
//                         width: 50,
//                         height: 50,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           // Jika URL invalid / offline
//                           return const Icon(Icons.person, size: 20);
//                         },
//                       )
//                       : const Icon(Icons.person, size: 20),
//             ),
//           ),
//           title: Text(
//             student.nama ?? "-",
//             style: const TextStyle(fontWeight: FontWeight.bold),
//           ),
//           subtitle: Text('Year of Entry: ${student.tahunAngkatan ?? "-"}'),
//           trailing: const Icon(
//             Icons.warning_amber_rounded,
//             color: Colors.orange,
//           ),
//           contentPadding: const EdgeInsets.all(12),
//         ),
//       ),
//     );
//   }
// }
