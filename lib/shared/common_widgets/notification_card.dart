import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  final IconData icon;
  final String message;

  const NotificationCard({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // The card
          Container(
            // margin: const EdgeInsets.only(left: 36),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.amber[100],
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 24,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // space for icon
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        message,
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
          ),
          // The circular icon
          Positioned(
            left: 0,
            child: Material(
              elevation: 4,
              shape: const CircleBorder(),
              color: Colors.white,
              child: CircleAvatar(
                radius: 28 / 2,
                backgroundColor: const Color(0xFFE3F2FD),
                child: Icon(icon, size: 20, color: Colors.amber),
              ),
            ),
          ),
        ],
      ),
    );
  }
}