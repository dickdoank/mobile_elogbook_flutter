// features/ppds/repository/presentation/view/resident/resident_ppds_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import '../../../../../../app/router/config/route_extention.dart';
import '../../view_model/repsitory_view_model.dart';

class ResidentRepositoryPpdsScreen extends StatefulWidget {
  const ResidentRepositoryPpdsScreen({super.key});

  @override
  State<ResidentRepositoryPpdsScreen> createState() =>
      _ResidentRepositoryPpdsScreenState();
}

class _ResidentRepositoryPpdsScreenState
    extends State<ResidentRepositoryPpdsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RepositoryViewModel>().loadInitial();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RepositoryViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Resident',
        onBackPressed: () => nav.toRepository(),
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: vm.onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),

          // Content
          Expanded(
            child: Builder(
              builder: (_) {
                if (vm.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (vm.error != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(vm.error!),
                    ),
                  );
                }

                // 🔥 Balikkan agar terbaru di atas
                final items = vm.residents.reversed.toList();
                if (items.isEmpty) {
                  return const Center(child: Text('No residents found.'));
                }

                return RefreshIndicator(
                  onRefresh: vm.refresh,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final r = items[index];

                      // === Mapping sesuai model baru ===
                      final name = (r.nama ?? r.nim ?? '-').toString();
                      final subtitleParts = <String>[];
                      if ((r.nim ?? '').toString().isNotEmpty) {
                        subtitleParts.add('NIM: ${r.nim}');
                      }
                      if ((r.jenisKelamin ?? '').toString().isNotEmpty) {
                        subtitleParts.add(r.jenisKelamin!);
                      }
                      final subtitle = subtitleParts.join(' • ');

                      final extra = (r.tahunAngkatan ?? '-').toString();
                      final avatarUrl = (r.avatar ?? '').toString();

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          color: const Color(0xFFBCDDFF),
                          child: ListTile(
                            onTap: () {
                              if (r.id != null) {
                                nav.toResidentPpdsDetail(r.id!);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('ID resident tidak tersedia'),
                                  ),
                                );
                              }
                            },
                            contentPadding: const EdgeInsets.all(16),
                            leading: CircleAvatar(
                              radius: 30,
                              backgroundImage:
                                  avatarUrl.isNotEmpty
                                      ? NetworkImage(avatarUrl)
                                      : null,
                              child:
                                  avatarUrl.isEmpty
                                      ? const Icon(Icons.person)
                                      : null,
                            ),
                            title: Text(
                              name.isNotEmpty ? name : '-',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (subtitle.isNotEmpty) Text(subtitle),
                                const SizedBox(height: 4),
                                Text(
                                  'Angkatan: ${extra.isNotEmpty ? extra : '-'}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            trailing: const Icon(Icons.chevron_right),
                          ),
                        ),
                      );
                    },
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
