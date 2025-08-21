import 'package:flutter/material.dart';

class EpaRepoListScreen extends StatelessWidget {
  final String departmentName;

  const EpaRepoListScreen({super.key, required this.departmentName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(departmentName)),
      body: Center(child: Text('Detail of $departmentName')),
    );
  }
}
