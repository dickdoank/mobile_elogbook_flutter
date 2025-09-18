import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/utils/di.dart';

import 'profile_model/profile_model.dart';
import 'view_model/profile_view_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  /// Helper: bikin ImageProvider dari string (path lokal / url / null)
  ImageProvider _providerFrom(String? v) {
    final val = (v ?? '').trim();
    if (val.isEmpty) {
      return const AssetImage('assets/avatar.jpg');
    }
    // Cek file lokal
    final file = File(val);
    if (file.existsSync()) return FileImage(file);

    // Cek URL http/https
    final uri = Uri.tryParse(val);
    if (uri != null && (uri.isScheme('http') || uri.isScheme('https'))) {
      return NetworkImage(val);
    }

    // Fallback
    return const AssetImage('assets/avatar.jpg');
  }

  Widget buildTextField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: (value.isNotEmpty) ? value : '-',
          readOnly: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final role = (appData.read(kKeyRoleName)?.toString() ?? '').trim();

    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel()..fetchProfile(role),
      child: Consumer<ProfileViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading || vm.profile == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final ProfileModel profile = vm.profile!;

          // === FIX: Tentukan avatar yang dipakai ===
          // 1) pakai dari API (profile.avatar) kalau ada
          // 2) fallback ke local storage kKeyAvatar (hasil pilih di EditProfile)
          final String avatarCandidate =
              (profile.avatar.isNotEmpty
                      ? profile.avatar
                      : (appData.read(kKeyAvatar)?.toString() ?? ''))
                  .trim();

          return Scaffold(
            appBar: AppBar(
              title: const Text(
                'PROFIL',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed:
                    () => Navigator.pop(
                      context,
                      true,
                    ), // biar Home bisa detect changed
              ),
              backgroundColor: const Color(0xFF003C91),
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF014A8F),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: _providerFrom(avatarCandidate),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          profile.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "${profile.role} ${profile.major}",
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          profile.university,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Column(
                        children: [
                          buildTextField('Academic Status:', profile.semester),
                          buildTextField(
                            'Faculty Name:',
                            profile.spesialisasi ?? '',
                          ),
                          buildTextField('Name:', profile.name),
                          buildTextField('Gender:', profile.gender),
                          buildTextField('Address:', profile.address),
                          buildTextField('Email:', profile.email),
                          buildTextField('Phone Number:', profile.phone),
                        ],
                      ),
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
