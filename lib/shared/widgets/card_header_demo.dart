import 'package:flutter/material.dart';
import 'card_header.dart';

class CardHeaderDemo extends StatefulWidget {
  const CardHeaderDemo({Key? key}) : super(key: key);

  @override
  State<CardHeaderDemo> createState() => _CardHeaderDemoState();
}

class _CardHeaderDemoState extends State<CardHeaderDemo> {
  bool showNotification = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CardHeader Show/Hide Notification')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CardHeader(
            profileImage: Icons.person,
            name: 'John Doe',
            position: 'Resident',
            semester: 'Semester 1',
            university: 'Sample University',
            notificationIcon: showNotification,
            notificationIconData: Icons.notifications,
            onNotificationTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Notification tapped!')));
            },
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                showNotification = !showNotification;
              });
            },
            child: Text(
              showNotification ? 'Hide Notification' : 'Show Notification',
            ),
          ),
        ],
      ),
    );
  }
}
