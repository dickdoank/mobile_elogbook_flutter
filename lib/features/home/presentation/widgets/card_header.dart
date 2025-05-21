import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:urolog/features/auth/presentation/profile/profile_screen.dart';

class CardHeader extends StatelessWidget {
  final IconData profileImage;
  final String name;
  final String position;
  final String semester;
  final String university;
  final IconData notificationIcon;

  const CardHeader({
    super.key,
    required this.profileImage,
    required this.name,
    required this.position,
    required this.notificationIcon,
    required this.semester,
    required this.university,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF084287), // Set the card background color here
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
              customBorder: const CircleBorder(),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: Colors.grey[300],
                child: Icon(profileImage, size: 28, color: Colors.white),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white, // Make name text visible
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    semester,
                    style: const TextStyle(
                      fontSize: 12,
                      color:
                      Colors
                          .white70, // Make position text visible but slightly muted
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    position,
                    style: const TextStyle(
                      fontSize: 12,
                      color:
                          Colors
                              .white70, // Make position text visible but slightly muted
                    ),
                  ),

                  const SizedBox(height: 4),
                  Text(
                    university,
                    style: const TextStyle(
                      fontSize: 12,
                      color:
                          Colors
                              .white70, // Make position text visible but slightly muted
                    ),
                  ),
                ],
              ),
            ),
            Icon(notificationIcon, size: 28, color: Colors.white),
            // Make icon visible
          ],
        ),
      ),
    );
  }
}
