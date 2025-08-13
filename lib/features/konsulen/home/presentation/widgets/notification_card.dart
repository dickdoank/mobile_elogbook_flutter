
import 'dart:async';
import 'package:flutter/material.dart';

class NotificationCard extends StatefulWidget {
  final IconData icon;
  final String message;

  const NotificationCard({
    super.key,
    required this.icon,
    required this.message,
  });

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Scale up (zoom in) from 1.0 to 1.25, then back to 1.0
    _scaleAnimation = TweenSequence<double>(
      [
        TweenSequenceItem(
          tween: Tween(begin: 1.0, end: 1.25).chain(CurveTween(curve: Curves.easeOut)),
          weight: 50,
        ),
        TweenSequenceItem(
          tween: Tween(begin: 1.25, end: 1.0).chain(CurveTween(curve: Curves.easeIn)),
          weight: 50,
        ),
      ],
    ).animate(_controller);

    // Start the animation and repeat every 0.5 seconds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward(from: 0);

      _timer = Timer.periodic(const Duration(milliseconds: 500), (_) {
        _controller.forward(from: 0);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: Colors.amber[100],
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 4,
                horizontal: 24,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.message,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Material(
                elevation: 0,
                shape: const CircleBorder(),
                color: Colors.white,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: const Color(0xFFA7D6FF),
                  child: Icon(widget.icon, size: 20, color: const Color(0xFFFFBF00)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
