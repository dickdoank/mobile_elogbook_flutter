// lib/features/konsulen/repository/presentation/view/epa_repo_kons_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../app/router/config/route_extention.dart';
import '../../../../../../shared/widgets/custom_app_bar.dart';
import '../../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import 'epa_assesment_repository_detail.dart';

class EpaAssesmentPpdsRepository extends StatefulWidget {
  const EpaAssesmentPpdsRepository({super.key});

  @override
  State<EpaAssesmentPpdsRepository> createState() =>
      _EpaAssesmentPpdsRepositoryState();
}

class _EpaAssesmentPpdsRepositoryState
    extends State<EpaAssesmentPpdsRepository> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EpaAssesmentViewModel()..loadProcedureGroupsOnly(),
      child: Consumer<EpaAssesmentViewModel>(
        builder: (context, vm, _) {
          final isLoading = vm.isLoading;
          final error = vm.error;

          final groups = vm.groups?.data ?? [];

          final q = _query.toLowerCase();
          // 🔥 filter lalu balik agar terbaru di atas
          final items =
              groups
                  .where((g) => (g.nama).toLowerCase().contains(q))
                  .toList()
                  .reversed
                  .toList();

          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: 'EPA Assessment',
              onBackPressed: () => nav.toRepository(),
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
                    onChanged: (v) => setState(() => _query = v),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Builder(
                      builder: (_) {
                        if (isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (error != null) {
                          return Center(child: Text(error));
                        }
                        if (items.isEmpty) {
                          return const Center(
                            child: Text('No EPA groups found.'),
                          );
                        }

                        return ListView.builder(
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final g = items[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) => EpaAssesmentRepositoryDetail(
                                          epaAssesmentId: g.id,
                                          group: g,
                                        ),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      g.nama,
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                    // const Icon(Icons.arrow_forward_ios),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
