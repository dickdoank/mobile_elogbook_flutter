import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/konsulen/repository/presentation/view_model/model_view_resident_repository_konsulen.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';
import '../../../../../../app/router/config/route_extention.dart';

class ResidentRepositoryScreen extends StatefulWidget {
  const ResidentRepositoryScreen({super.key});

  @override
  State<ResidentRepositoryScreen> createState() =>
      _ResidentRepositoryScreenState();
}

class _ResidentRepositoryScreenState extends State<ResidentRepositoryScreen> {
  int? _konsulenId;

  @override
  void initState() {
    super.initState();
    _konsulenId = appData.read(kKeyKonsulenId);

    // Fetch data saat screen di-load
    Future.microtask(() {
      if (_konsulenId != null) {
        Provider.of<ModelViewResidentRepositoryKonsulen>(
          context,
          listen: false,
        ).fetchResidents(_konsulenId!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final doctorVM = Provider.of<ModelViewResidentRepositoryKonsulen>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Resident',
        onBackPressed: () {
          nav.toRepositoryKonsulen();
        },
      ),
      body: Column(
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: doctorVM.search,
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),

          // Loading indicator
          if (doctorVM.isLoading) const LinearProgressIndicator(),

          // Error message
          if (doctorVM.errorMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                doctorVM.errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            ),

          // List of residents
          Expanded(
            child: ListView.builder(
              itemCount: doctorVM.residents.length,
              itemBuilder: (context, index) {
                final doctor = doctorVM.residents[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: const DecorationImage(
                        image: AssetImage(
                          "assets/images/bg_list_data_blue.png",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: ListTile(
                      onTap: () {
                        nav.toResidentDetailKonsulen(doctor: doctor);
                      },
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey.shade300,
                        foregroundImage: _getAvatarImage(doctor.avatar),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      title: Text(
                        doctor.nama ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doctor.jurusan ?? '',
                            style: const TextStyle(color: Colors.black),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            doctor.jurusan ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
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

  /// Helper untuk load avatar
  ImageProvider? _getAvatarImage(String? url) {
    if (url == null || url.isEmpty) return null;

    // Kalau URL ada "svg" -> fallback ke placeholder (null biar icon tampil)
    if (url.toLowerCase().contains('.svg')) return null;

    try {
      return NetworkImage(url);
    } catch (_) {
      return null;
    }
  }
}
