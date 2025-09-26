// lib/features/ppds/repository/presentation/view/teaching_staff/teaching_staff_ppds.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import '../../../../../../app/router/config/route_extention.dart';
import '../../../../epa_assessment/presentation/view_model/epa_assesment_view_model.dart';
import '../../../../epa_assessment/model/konsulen_response_response_model.dart';

class TeachingStaffPpdsScreen extends StatefulWidget {
  const TeachingStaffPpdsScreen({super.key});

  @override
  State<TeachingStaffPpdsScreen> createState() =>
      _TeachingStaffPpdsScreenState();
}

class _TeachingStaffPpdsScreenState extends State<TeachingStaffPpdsScreen> {
  String _query = '';

  @override
  void initState() {
    super.initState();
    // Load konsulen berdasarkan Rumah Sakit ID yang tersimpan saat login
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EpaAssesmentViewModel>().loadKonsulenOnlyByStoredHospital();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EpaAssesmentViewModel>();

    final bool isLoading = vm.isLoading;
    final String? error = vm.error;

    // === Strong-typed list dari VM ===
    final List<DataKonsulenResponse> all = vm.konsulenList;

    // Filter lokal
    final q = _query.toLowerCase();
    final List<DataKonsulenResponse> filtered =
        all.where((k) {
          final name = (k.nama).toLowerCase();
          final spec = (k.spesialisasi).toLowerCase();
          final grad = (k.lulusan).toLowerCase();
          return name.contains(q) || spec.contains(q) || grad.contains(q);
        }).toList();

    // 🔥 Balikkan urutan supaya data terbaru ada di paling atas
    final items = filtered.reversed.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Teaching Staff',
        onBackPressed: () => nav.toRepository(),
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search by name / specialization / graduate',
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
                if (isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (error != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(error),
                    ),
                  );
                }
                if (items.isEmpty) {
                  return const Center(child: Text('No teaching staff found.'));
                }

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final konsulenList = items[index];

                    final name = konsulenList.nama;
                    // pilih apa yang mau ditampilkan sebagai “title”
                    final title =
                        konsulenList.spesialisasi.isNotEmpty
                            ? konsulenList.spesialisasi
                            : (konsulenList.lulusan.isNotEmpty
                                ? konsulenList.lulusan
                                : '');
                    // respons tidak bawa RS name (showRelatedData:false) → fallback
                    final hospital = '-';
                    final avatarUrl = konsulenList.avatar;

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        color: const Color(0xFFFFF3C0),
                        child: ListTile(
                          onTap: () {
                            nav.toTeachingStaffpPpdsDetail(konsulenList.id);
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
                            name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (title.isNotEmpty) Text(title),
                              const SizedBox(height: 4),
                              Text(
                                hospital,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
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
    );
  }
}
