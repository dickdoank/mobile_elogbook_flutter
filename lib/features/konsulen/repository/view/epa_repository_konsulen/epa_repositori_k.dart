import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/repository/model/epa_repository_konsulen/model_view_epa_repository.dart';
import 'package:urolog/features/konsulen/repository/view/epa_repository_konsulen/epa_repo_kons_screen.dart';

class EpaRepositoriK extends StatelessWidget {
  const EpaRepositoriK({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ModelViewEpaRepository(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const EpaRepoKonsScreen(),
      ),
    );
  }
}