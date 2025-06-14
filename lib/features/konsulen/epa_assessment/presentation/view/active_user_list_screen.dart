import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/active_assessment_model.dart';

class ActiveUserListScreen extends StatelessWidget {
  final ActiveAssessmentModel assessment;

  const ActiveUserListScreen({Key? key, required this.assessment}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Procedure Log'),
        leading: BackButton(),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.yellow.shade100,
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Active Assessment',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text('Last entry: 10 April, 2025'),
                  ],
                ),
                const Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: assessment.users.length,
              itemBuilder: (context, index) {
                final user = assessment.users[index];
                return Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 5,
                        color: Colors.grey.withOpacity(0.2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(user.imageUrl),
                    ),
                    title: Text(user.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.semester),
                        Text('${user.program}\n${user.university}'),
                      ],
                    ),
                    trailing: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        const Icon(Icons.notifications_none),
                        if (user.notifications > 0)
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${user.notifications}',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
