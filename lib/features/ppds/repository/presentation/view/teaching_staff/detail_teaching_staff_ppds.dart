// lib/features/ppds/repository/presentation/view/teaching_staff/detail_teaching_staff_ppds.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/ppds/repository/presentation/view_model/repository_detail_view_model.dart';

class TeachingStaffDetailScreenPpds extends StatefulWidget {
  final int konsulenId;
  const TeachingStaffDetailScreenPpds({super.key, required this.konsulenId});

  @override
  State<TeachingStaffDetailScreenPpds> createState() =>
      _TeachingStaffDetailScreenPpdsState();
}

class _TeachingStaffDetailScreenPpdsState
    extends State<TeachingStaffDetailScreenPpds> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) =>
              RepositoryDetailViewModel()
                ..loadTeachingStaffDetail(widget.konsulenId),
      child: Consumer<RepositoryDetailViewModel>(
        builder: (context, vm, _) {
          final isLoading = vm.isLoading;
          final error = vm.error;
          final detail = vm.teachingStaffDetail;

          return Scaffold(
            appBar: AppBar(
              backgroundColor: const Color(0xFF0A4283),
              elevation: 0,
              title: const Text(
                'Teaching Staff',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.info_outline, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
            backgroundColor: Colors.white,
            body: Builder(
              builder: (_) {
                if (isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (error != null) {
                  return Center(child: Text(error));
                }
                if (detail == null || detail.data == null) {
                  return const Center(child: Text("No detail available"));
                }

                final d = detail.data!;
                final universityName =
                    (d.universitas != null && d.universitas!.isNotEmpty)
                        ? (d.universitas!.first.nama ?? '-')
                        : '-';
                final universityEmail =
                    (d.universitas != null && d.universitas!.isNotEmpty)
                        ? (d.universitas!.first.email ?? '-')
                        : '-';
                final universityPhone =
                    (d.universitas != null && d.universitas!.isNotEmpty)
                        ? (d.universitas!.first.noTelp ?? '-')
                        : '-';
                final hospitalName =
                    (d.rumahSakits != null && d.rumahSakits!.isNotEmpty)
                        ? (d.rumahSakits!.first.nama ?? '-')
                        : '-';

                return Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      color: const Color(0xFF0A4283),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage:
                                (d.avatar != null && d.avatar!.isNotEmpty)
                                    ? NetworkImage(d.avatar!)
                                    : null,
                            child:
                                (d.avatar == null || d.avatar!.isEmpty)
                                    ? const Icon(
                                      Icons.person,
                                      size: 40,
                                      color: Colors.white,
                                    )
                                    : null,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            d.nama ?? '-',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            d.spesialisasi ?? '-',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Fields
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProfileField(
                              label: 'University:',
                              value: universityName,
                            ),
                            ProfileField(
                              label: 'Hospital:',
                              value: hospitalName,
                            ),
                            ProfileField(label: 'Name', value: d.nama ?? '-'),
                            ProfileField(
                              label: 'Specialist',
                              value: d.spesialisasi ?? '-',
                            ),
                            ProfileField(
                              label: 'Email',
                              value: universityEmail,
                            ),
                            ProfileField(
                              label: 'Phone Number',
                              value: universityPhone,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const ProfileField({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          TextFormField(
            initialValue: value,
            readOnly: true,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: const Color(0xFFF5F9FC),
            ),
          ),
        ],
      ),
    );
  }
}
