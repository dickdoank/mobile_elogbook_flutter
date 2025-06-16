import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/repository/model/epa_repository_konsulen/model_view_epa_repository.dart';

import '../../../../../gen/assets.gen.dart';
import 'epa_repo_list_screen.dart';

class EpaRepoKonsScreen extends StatelessWidget {
  const EpaRepoKonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ModelViewEpaRepository>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('EPA Assessment'),
        leading: IconButton(
          icon: SvgPicture.asset(Assets.icons.backNavigator),
          onPressed: () {
            nav.toRepositoryKonsulen();
          },
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: vm.search,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: vm.departments.length,
                itemBuilder: (context, index) {
                  final dept = vm.departments[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) =>
                                  EpaRepoListScreen(departmentName: dept.name),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(dept.name, style: const TextStyle(fontSize: 16)),
                          const Icon(Icons.arrow_forward_ios),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
