import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/utils/di.dart';

import 'profile_model/profile_model.dart';
import 'view_model/profile_view_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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

          return Scaffold(
            appBar: AppBar(
              title: const Text(
                'PROFIL',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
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
                          backgroundImage:
                              (profile.avatar.isEmpty)
                                  ? const AssetImage('assets/avatar.jpg')
                                      as ImageProvider
                                  : NetworkImage(profile.avatar),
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
                          // buildTextField('Hospital:', profile.hospital),
                          buildTextField(
                            'Faculty Name:',
                            profile.spesialisasi ?? '',
                          ),
                          // buildTextField('Stase:', profile.major),
                          buildTextField('Name:', profile.name),
                          // buildTextField('Role:', profile.role),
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
