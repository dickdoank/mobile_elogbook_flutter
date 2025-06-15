import 'package:flutter/material.dart';

class DummyUser {
  final String name;
  final String statusId;
  final String desc;
  final List<DummyUser> children;

  DummyUser({
    required this.name,
    required this.statusId,
    required this.desc,
    this.children = const [],
  });
}

final List<DummyUser> dummyUsers = [
  DummyUser(
    name: 'Parent 1',
    statusId: '13',
    desc: 'Parent 1 Desc',
    children: [
      DummyUser(name: 'Child 1-1', statusId: '12', desc: 'Child 1-1 Desc'),
      DummyUser(
        name: 'Child 1-2',
        statusId: '11',
        desc: 'Child 1-2 Desc',
        children: [
          DummyUser(
            name: 'Grandchild 1-2-1',
            statusId: '12',
            desc: 'Grandchild 1-2-1 Desc',
          ),
        ],
      ),
    ],
  ),
  DummyUser(name: 'Parent 2', statusId: '12', desc: 'Parent 2 Desc'),
  DummyUser(name: 'Parent 3', statusId: '11', desc: 'Parent 3 Desc'),
];

class ExpandableUserCard extends StatelessWidget {
  final DummyUser user;
  const ExpandableUserCard({Key? key, required this.user}) : super(key: key);

  Color getCardColor(String statusId) {
    if (statusId == '13') return Colors.yellow[700]!;
    if (statusId == '12') return Colors.blue[300]!;
    return Colors.grey[200]!;
  }

  @override
  Widget build(BuildContext context) {
    if (user.children.isEmpty) {
      return Card(
        color: getCardColor(user.statusId),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  user.desc,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ),
              if (user.statusId == '12')
                Icon(Icons.check_circle, color: Colors.green[700], size: 28),
            ],
          ),
        ),
      );
    } else {
      return Card(
        color: getCardColor(user.statusId),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.only(bottom: 12),
        child: ExpansionTile(
          title: Row(
            children: [
              Expanded(
                child: Text(
                  user.desc,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ),
              if (user.statusId == '12')
                Icon(Icons.check_circle, color: Colors.green[700], size: 28),
            ],
          ),
          children:
              user.children
                  .map(
                    (child) => Padding(
                      padding: const EdgeInsets.only(left: 16.0),
                      child: ExpandableUserCard(user: child),
                    ),
                  )
                  .toList(),
        ),
      );
    }
  }
}

class ExpandableCardSampleScreen extends StatelessWidget {
  const ExpandableCardSampleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expandable Card Sample')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children:
            dummyUsers.map((user) => ExpandableUserCard(user: user)).toList(),
      ),
    );
  }
}
