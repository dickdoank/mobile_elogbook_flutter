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
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFCCE5FF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey.shade300,
            child: ClipOval(
              child:
                  student.avatar != null
                      ? Image.network(
                        student.avatar!,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Jika URL invalid / offline
                          return const Icon(Icons.person, size: 28);
                        },
                      )
                      : const Icon(Icons.person, size: 28),
            ),
          ),
          title: Text(
            student.nama ?? "-",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text('Year of Entry: ${student.tahunAngkatan ?? "-"}'),
          trailing: const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
          ),
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }
}
