import 'package:flutter/material.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/auth/presentation/profile/profile_screen.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/shared/component/gender_profile_avatar.dart';
import 'package:urolog/shared/component/notification_icon.dart';
import 'package:urolog/shared/component/text_custom.dart';
import 'package:urolog/utils/di.dart';
import 'package:shimmer/shimmer.dart';

class CardHeader extends StatelessWidget {
  final IconData profileImage; // kept for API-compat (unused now)
  final String name;
  final String position;
  final String semester;
  final String university;
  final bool notificationIcon;
  final IconData notificationIconData;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onProfileTap;
  final bool showNotification;

  const CardHeader({
    super.key,
    required this.profileImage,
    required this.name,
    required this.position,
    this.notificationIcon = true,
    this.showNotification = true,
    this.notificationIconData = Icons.notifications,
    required this.semester,
    required this.university,
    this.onNotificationTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    // Read avatar url & gender from local storage (sync read, as in your project)
    final String avatarUrl =
        (appData.read(kKeyAvatar)?.toString() ?? '').trim();
    final String gender = (appData.read(kKeyGender)?.toString() ?? '').trim();

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;
        final circleDiameter = cardWidth * 0.38; // kept (not used directly)
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const RadialGradient(
              center: Alignment.topLeft,
              radius: 1.2,
              colors: [Color(0xFF084287), Color(0xFF60B5FF)],
              stops: [0.0, 1.0],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: -30,
                child: SizedBox(
                  width: 270,
                  height: 200,
                  child: Shimmer.fromColors(
                    baseColor: Colors.white.withValues(alpha: 0.48),
                    highlightColor: Colors.white.withValues(alpha: 0.98),
                    child: Opacity(
                      opacity: 0.80,
                      child: Image.asset(
                        Assets.images.waveLine.path,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
              Card(
                color: Colors.transparent,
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
                                  builder: (context) => const ProfileScreen(),
                                ),
                              );
                            },
                        customBorder: const CircleBorder(),
                        child: _AvatarView(
                          avatarUrl: avatarUrl,
                          gender: gender,
                          size: 70, // same visual size as before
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
                      showNotification
                          ? InkWell(
                            onTap: onNotificationTap,
                            borderRadius: BorderRadius.circular(20),
                            child: NotificationIcon(
                              hasNotification: notificationIcon,
                            ),
                          )
                          : const SizedBox(height: 0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Small wrapper to keep your UI but source image from kKeyAvatar if available.
/// Falls back to GenderProfileAvatar (uses gender) when no avatar URL.
class _AvatarView extends StatelessWidget {
  final String avatarUrl;
  final String gender;
  final double size;

  const _AvatarView({
    required this.avatarUrl,
    required this.gender,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    if (avatarUrl.isNotEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundImage: NetworkImage(avatarUrl),
      );
    }
    // fallback exactly like before
    return GenderProfileAvatar(gender: gender, size: size);
    // If your GenderProfileAvatar previously received something else,
    // it's still the same usage as in your code, just with the real gender.
  }
}

class _WaveLinePainter extends CustomPainter {
  final Color color;
  _WaveLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;

    final path = Path();

    const int lineCount = 20;
    for (int i = 0; i < lineCount; i++) {
      final double offset = i * 2.0;
      path.moveTo(0, size.height * 0.5 - offset);
      path.cubicTo(
        size.width * 0.25,
        size.height * 0.1 - offset,
        size.width * 0.75,
        size.height * 0.9 - offset,
        size.width,
        size.height * 0.5 - offset,
      );
      canvas.drawPath(path, paint);
      path.reset();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
