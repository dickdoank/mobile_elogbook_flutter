import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/auth/presentation/profile/profile_screen.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/component/gender_profile_avatar.dart';
import 'package:urolog/shared/component/notification_icon.dart';
import 'package:urolog/shared/component/text_custom.dart';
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
  final VoidCallback? onProfileTap;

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
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;
        final circleDiameter = cardWidth * 0.38;
        return Stack(
          children: [
            Card(
              color: AppColors.mainBlueColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    InkWell(
                      onTap:
                          onProfileTap ??
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProfileScreen(),
                              ),
                            );
                          },
                      customBorder: const CircleBorder(),
                      child: GenderProfileAvatar(
                        gender: appData.read(kKeyGender),
                        size: 70,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextCustom(
                            text: name,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          TextCustom(text: semester),
                          TextCustom(text: position),
                          TextCustom(text: university),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: onNotificationTap,
                      borderRadius: BorderRadius.circular(20),
                      child: NotificationIcon(
                        hasNotification: notificationIcon,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Quarter circle background
            Positioned(
              top: 0,
              right: 0,
              child: SizedBox(
                width: circleDiameter,
                height: circleDiameter,
                child: CustomPaint(
                  painter: _QuarterCirclePainter(
                    color: Colors.white.withOpacity(0.15),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _QuarterCirclePainter extends CustomPainter {
  final Color color;
  _QuarterCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..style = PaintingStyle.fill;
    final path = Path();
    // Draw top right quarter circle (circle center is at top right, visible part inside card)
    path.moveTo(size.width, 0);
    path.arcTo(
      Rect.fromCircle(center: Offset(size.width, 0), radius: size.width),
      math.pi,
      -math.pi / 2,
      false,
    );
    path.lineTo(size.width, 0);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
