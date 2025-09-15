import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/repository/model/resident/model_view_resident_repository.dart';
import 'package:urolog/features/konsulen/repository/presentation/view/resident/resident_repository_screen.dart';
import 'package:urolog/features/konsulen/repository/presentation/view_model/model_view_resident_repository_konsulen.dart';

class ResidentRepository extends StatelessWidget {
  const ResidentRepository({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ModelViewResidentRepositoryKonsulen(),
      child: const MyAppTeaching(),
    );
  }
}

class MyAppTeaching extends StatelessWidget {
  const MyAppTeaching({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ResidentRepositoryScreen(),
    );
  }
}
