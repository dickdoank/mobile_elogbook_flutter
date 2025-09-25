import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../profile/profile_model/profile_model.dart';
import '../profile/view_model/profile_view_model.dart';
import '../../../../database/model/profile/edit_profile_request.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final Color primaryBlue = const Color(0xFF014A8F);

  // header
  String _nameHeader = '';
  String _roleHeader = '';
  String _majorHeader = '';
  String _universityHeader = '';

  // form
  final _nameC = TextEditingController();
  final _addressC = TextEditingController();
  final _emailC = TextEditingController();
  final _phoneC = TextEditingController();

  // state gambar yang DIPILIH user (bukan disimpan lokal)
  XFile? _pickedImage;

  bool _appliedFromVm = false;

  @override
  void dispose() {
    _nameC.dispose();
    _addressC.dispose();
    _emailC.dispose();
    _phoneC.dispose();
    super.dispose();
  }

  void _applyProfile(ProfileModel p) {
    if (_appliedFromVm) return;

    _nameHeader = p.name;
    _roleHeader = p.role;
    _majorHeader = p.major;
    _universityHeader = p.university;

    _nameC.text = p.name;
    _addressC.text = p.address;
    _emailC.text = p.email;
    _phoneC.text = p.phone;

    _appliedFromVm = true;
  }

  Future<void> _pickAvatar() async {
    try {
      final picker = ImagePicker();
      final XFile? picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (picked == null) return;

      setState(() {
        _pickedImage = picked; // langsung pakai untuk preview & upload
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal memilih foto: $e')));
    }
  }

  ImageProvider _avatarProvider(ProfileModel profile) {
    // 1) foto baru yang dipilih user → FileImage
    if (_pickedImage != null && _pickedImage!.path.isNotEmpty) {
      final f = File(_pickedImage!.path);
      if (f.existsSync()) return FileImage(f);
    }
    // 2) URL dari API → NetworkImage
    final url = profile.avatar.trim();
    if (url.isNotEmpty) return NetworkImage(url);

    // 3) fallback asset
    return const AssetImage('assets/avatar.jpg');
  }

  Future<void> _save(ProfileViewModel vm) async {
    try {
      File? file;
      if (_pickedImage != null && _pickedImage!.path.isNotEmpty) {
        file = File(_pickedImage!.path);
      }

      final req = ProfileEditRequestModel(
        name: _nameC.text.trim(),
        alamat: _addressC.text.trim(),
        email: _emailC.text.trim(),
        noTelp: _phoneC.text.trim(),
        avatar: file,
      );

      final ok = await vm.editProfile(req);
      if (!mounted) return;

      if (ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profil berhasil diperbarui ✔')),
        );

        // re-fetch otomatis sesuai role terakhir yg dipakai VM
        await vm.fetchProfileAuto(preferredRole: vm.lastRole);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal update: ${vm.error ?? 'unknown'}')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Gunakan fetchProfileAuto() agar otomatis deteksi PPDS/Konsulen
    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel()..fetchProfileAuto(),
      child: Consumer<ProfileViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading || vm.profile == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final ProfileModel profile = vm.profile!;
          _applyProfile(profile);

          return Scaffold(
            appBar: AppBar(
              title: const Text(
                'EDIT PROFIL',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              centerTitle: true,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
              backgroundColor: const Color(0xFF003C91),
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: primaryBlue,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundImage: _avatarProvider(profile),
                            ),
                            InkWell(
                              onTap: _pickAvatar,
                              child: const CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.edit,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _nameHeader.isEmpty ? '-' : _nameHeader,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          [
                            _roleHeader,
                            _majorHeader,
                          ].where((e) => e.isNotEmpty).join(' '),
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _universityHeader.isEmpty ? '-' : _universityHeader,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // form
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        _buildTextField('Name', _nameC),
                        _buildTextField('Address', _addressC, maxLines: 3),
                        _buildTextField('Email', _emailC),
                        _buildTextField('Phone Number', _phoneC),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _save(vm),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF003C91),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 50,
                                vertical: 14,
                              ),
                            ),
                            child:
                                vm.isSaving
                                    ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                    : const Text('Simpan'),
                          ),
                        ),
                      ],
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

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFF5FAFF),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.blue.shade100),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.blue.shade100),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
