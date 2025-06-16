import 'package:flutter/material.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/auth/presentation/profile/profile_screen.dart';
import 'package:urolog/shared/widgets/gender_profile_avatar.dart';
import 'package:urolog/utils/di.dart';

class CardHeader extends StatelessWidget {
  final IconData profileImage;
  final String name;
  final String position;
  final String semester;
  final String university;
  final bool notificationIcon;
  final IconData notificationIconData;
  final VoidCallback? onNotificationTap;

  const CardHeader({
    super.key,
    required this.profileImage,
    required this.name,
    required this.position,
    this.notificationIcon = true,
    this.notificationIconData = Icons.notifications,
    required this.semester,
    required this.university,
    this.onNotificationTap,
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
              child: GenderProfileAvatar(
                gender: appData.read(kKeyGender), // "P", "L", or null
                size: 70,
                // imageUrl: optional, if you want to override kKeyImageUrlPath
                // defaultAvatarAsset: optional, if you want to use a custom asset path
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
            if (notificationIcon)
              InkWell(
                onTap: onNotificationTap,
                borderRadius: BorderRadius.circular(20),
                child: Icon(
                  notificationIconData,
                  size: 28,
                  color: Colors.white,
                ),
              ),
            // Make icon visible
          ],
        ),
      ),
    );
  }
}
