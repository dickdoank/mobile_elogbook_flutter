import 'package:flutter/material.dart';

class NotificationPpdsScreen extends StatefulWidget {
  const NotificationPpdsScreen({super.key});

  @override
  State<NotificationPpdsScreen> createState() => _NotificationPpdsScreenState();
}

class AssessmentItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final bool isActive;

  AssessmentItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    this.isActive = true,
  });
}

class _NotificationPpdsScreenState extends State<NotificationPpdsScreen> {
  // Track which assessment is expanded

  @override
  void initState() {
    super.initState();
  }

  final Map<String, List<AssessmentItem>> data = {
    'Hari ini': [
      AssessmentItem(
        title: 'Assessment Required',
        subtitle: 'Perform Assessment',
        icon: Icons.check_circle,
        iconColor: Colors.green,
      ),
      AssessmentItem(
        title: 'Mini CEX Required',
        subtitle: 'Perform Mini CEX',
        icon: Icons.check_circle,
        iconColor: Colors.green,
      ),
      AssessmentItem(
        title: 'Research Verification',
        subtitle: 'Perform Verification',
        icon: Icons.check_circle,
        iconColor: Colors.green,
      ),
      AssessmentItem(
        title: 'Assessment Discarded',
        subtitle: 'Assessment Overdue by More Than 30 Days',
        icon: Icons.cancel,
        iconColor: Colors.red,
      ),
    ],
    'Kemarin': List.generate(
      4,
      (index) => AssessmentItem(
        title: index == 3 ? 'LogBook Sudah Dinilai' : 'Assessment Required',
        subtitle: 'Perform Assessment',
        icon: Icons.check_circle,
        iconColor: Colors.grey,
        isActive: false,
      ),
    ),
    '26 Maret': List.generate(
      4,
      (index) => AssessmentItem(
        title: 'Assessment Required',
        subtitle: 'Perform Assessment',
        icon: Icons.check_circle,
        iconColor: Colors.grey,
        isActive: false,
      ),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        children:
            data.entries.map((entry) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                    child: Text(
                      entry.key,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  ...entry.value.map(
                    (item) => Opacity(
                      opacity: item.isActive ? 1.0 : 0.4,
                      child: Card(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Icon(item.icon, color: item.iconColor),
                          title: Text(item.title),
                          subtitle: Text(item.subtitle),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
      ),
    );
  }
}
