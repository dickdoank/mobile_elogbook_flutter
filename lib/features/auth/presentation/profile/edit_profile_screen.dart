import 'dart:io';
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
  final Color primaryBlue = const Color(0xFF084287);

  String _nameHeader = '';
  String _roleHeader = '';
  String _majorHeader = '';
  String _universityHeader = '';

  final _nameC = TextEditingController();
  final _dobC = TextEditingController();
  final _genderC = TextEditingController();
  final _emailC = TextEditingController();
  final _phoneC = TextEditingController();

  XFile? _pickedImage;
  bool _appliedFromVm = false;

  // simpan DOB yang aktif agar initialDate konsisten
  DateTime? _selectedDob;

  @override
  void dispose() {
    _nameC.dispose();
    _dobC.dispose();
    _genderC.dispose();
    _emailC.dispose();
    _phoneC.dispose();
    super.dispose();
  }

  // Helper: parse "dd/MM/yyyy" atau ISO ke DateTime
  DateTime? _parseDob(String s) {
    s = s.trim();
    if (s.isEmpty || s == '**') return null;
    // format dd/MM/yyyy
    final parts = s.split('/');
    if (parts.length == 3) {
      final d = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final y = int.tryParse(parts[2]);
      if (d != null && m != null && y != null) {
        return DateTime(y, m, d);
      }
    }
    // fallback ISO
    try {
      return DateTime.parse(s);
    } catch (_) {
      return null;
    }
  }

  // Helper: deteksi role konsulen
  bool _isKonsulen(String role) {
    final r = role.toLowerCase();
    return r.contains('konsulen') ||
        r == 'konsultan'; // jaga-jaga variasi penamaan
  }

  void _applyProfile(ProfileModel p) {
    if (_appliedFromVm) return;
    _nameHeader = p.name;
    _roleHeader = p.role;
    _majorHeader = p.major;
    _universityHeader = p.university;

    _nameC.text = p.name;

    // pertahankan nilai seperti sebelumnya
    _dobC.text = "**";

    // siapkan nilai awal internal (kalau backend punya dob)
    _selectedDob = _parseDob(p.dob ?? p.dob ?? '');

    _genderC.text = p.gender;
    _emailC.text = p.email;
    _phoneC.text = p.phone;
    _appliedFromVm = true;
  }

  Future<void> _pickAvatar() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;
      setState(() {
        _pickedImage = picked;
      });
    } catch (_) {}
  }

  ImageProvider _avatarProvider(ProfileModel profile) {
    if (_pickedImage != null && _pickedImage!.path.isNotEmpty) {
      final f = File(_pickedImage!.path);
      if (f.existsSync()) return FileImage(f);
    }
    final url = profile.avatar.trim();
    if (url.isNotEmpty) return NetworkImage(url);
    return const AssetImage('assets/avatar.jpg');
  }

  Future<void> _pickDate() async {
    // initialDate: prioritas dari _selectedDob, lalu parse _dobC, fallback default
    final initial =
        _selectedDob ?? _parseDob(_dobC.text) ?? DateTime(1990, 1, 1);

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );
    if (picked != null) {
      setState(() {
        _selectedDob =
            picked; // simpan agar buka berikutnya tetap di tanggal ini
        _dobC.text =
            "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  Future<void> _save(ProfileViewModel vm) async {
    File? file;
    if (_pickedImage != null && _pickedImage!.path.isNotEmpty) {
      file = File(_pickedImage!.path);
    }
    final req = ProfileEditRequestModel(
      name: _nameC.text.trim(),
      alamat: "",
      email: _emailC.text.trim(),
      noTelp: _phoneC.text.trim(),
      avatar: file,
    );
    final ok = await vm.editProfile(req);
    if (!mounted) return;
    if (ok) {
      _showAutoCloseDialog(
        title: "Profil berhasil diperbarui ✔",
        message: "Data Anda telah tersimpan dengan aman.",
        isSuccess: true,
      );
      await vm.fetchProfileAuto(preferredRole: vm.lastRole);
    } else {
      _showAutoCloseDialog(
        title: "Gagal Update",
        message: vm.error ?? "unknown error",
        isSuccess: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel()..fetchProfileAuto(),
      child: Consumer<ProfileViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading || vm.profile == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final profile = vm.profile!;
          _applyProfile(profile);

          final hideDob = _isKonsulen(
            profile.role,
          ); // ⬅️ hide DOB jika konsulen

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
              backgroundColor: primaryBlue, // transparan
              elevation: 0, // hilangin bayangan
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  // Header warna solid
                  Container(
                    height: 200,
                    width: double.infinity,
                    color: primaryBlue,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 45,
                              backgroundImage: _avatarProvider(profile),
                            ),
                            InkWell(
                              onTap: _pickAvatar,
                              child: const CircleAvatar(
                                radius: 16,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.camera_alt,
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
                          _roleHeader,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _universityHeader.isEmpty ? '-' : _universityHeader,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Form
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildTextField('Name', _nameC),

                        // ⬇️ DOB hanya tampil jika BUKAN konsulen
                        if (!hideDob)
                          GestureDetector(
                            onTap: _pickDate,
                            child: AbsorbPointer(
                              child: _buildTextField('Date of Birth', _dobC),
                            ),
                          ),

                        _buildTextField('Gender', _genderC),
                        _buildTextField('Email', _emailC),
                        _buildTextField('Phone Number', _phoneC),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _save(vm),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryBlue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child:
                                vm.isSaving
                                    ? const CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                    : const Text(
                                      'Simpan',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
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

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            controller: controller,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: primaryBlue, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAutoCloseDialog({
    required String title,
    required String message,
    required bool isSuccess,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (ctx, anim1, anim2) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (ctx, anim, _, child) {
        final curvedValue = Curves.easeOutBack.transform(anim.value) - 1.0;
        return Opacity(
          opacity: anim.value,
          child: Transform.scale(
            scale: 1 + curvedValue * 0.2,
            child: Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF084287),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 20),
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey.shade100,
                      child: Icon(
                        isSuccess ? Icons.check_circle : Icons.error,
                        size: 40,
                        color: isSuccess ? const Color(0xFF084287) : Colors.red,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    });
  }
}
