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

  @override
  void dispose() {
    _nameC.dispose();
    _dobC.dispose();
    _genderC.dispose();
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
    _dobC.text = "**";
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
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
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

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';

// import '../profile/profile_model/profile_model.dart';
// import '../profile/view_model/profile_view_model.dart';
// import '../../../../database/model/profile/edit_profile_request.dart';

// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({super.key});

//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//   final Color primaryBlue = const Color(0xFF014A8F);

//   // header
//   String _nameHeader = '';
//   String _roleHeader = '';
//   String _majorHeader = '';
//   String _universityHeader = '';

//   // form
//   final _nameC = TextEditingController();
//   final _addressC = TextEditingController();
//   final _emailC = TextEditingController();
//   final _phoneC = TextEditingController();

//   // state gambar yang DIPILIH user (bukan disimpan lokal)
//   XFile? _pickedImage;

//   bool _appliedFromVm = false;

//   @override
//   void dispose() {
//     _nameC.dispose();
//     _addressC.dispose();
//     _emailC.dispose();
//     _phoneC.dispose();
//     super.dispose();
//   }

//   void _applyProfile(ProfileModel p) {
//     if (_appliedFromVm) return;

//     _nameHeader = p.name;
//     _roleHeader = p.role;
//     _majorHeader = p.major;
//     _universityHeader = p.university;

//     _nameC.text = p.name;
//     _addressC.text = p.address;
//     _emailC.text = p.email;
//     _phoneC.text = p.phone;

//     _appliedFromVm = true;
//   }

//   Future<void> _pickAvatar() async {
//     try {
//       final picker = ImagePicker();
//       final XFile? picked = await picker.pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 85,
//       );
//       if (picked == null) return;

//       setState(() {
//         _pickedImage = picked; // langsung pakai untuk preview & upload
//       });
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Gagal memilih foto: $e')));
//     }
//   }

//   ImageProvider _avatarProvider(ProfileModel profile) {
//     // 1) foto baru yang dipilih user → FileImage
//     if (_pickedImage != null && _pickedImage!.path.isNotEmpty) {
//       final f = File(_pickedImage!.path);
//       if (f.existsSync()) return FileImage(f);
//     }
//     // 2) URL dari API → NetworkImage
//     final url = profile.avatar.trim();
//     if (url.isNotEmpty) return NetworkImage(url);

//     // 3) fallback asset
//     return const AssetImage('assets/avatar.jpg');
//   }

//   Future<void> _save(ProfileViewModel vm) async {
//     try {
//       File? file;
//       if (_pickedImage != null && _pickedImage!.path.isNotEmpty) {
//         file = File(_pickedImage!.path);
//       }

//       final req = ProfileEditRequestModel(
//         name: _nameC.text.trim(),
//         alamat: _addressC.text.trim(),
//         email: _emailC.text.trim(),
//         noTelp: _phoneC.text.trim(),
//         avatar: file,
//       );

//       final ok = await vm.editProfile(req);
//       if (!mounted) return;

//       if (ok) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Profil berhasil diperbarui ✔')),
//         );

//         // re-fetch otomatis sesuai role terakhir yg dipakai VM
//         await vm.fetchProfileAuto(preferredRole: vm.lastRole);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Gagal update: ${vm.error ?? 'unknown'}')),
//         );
//       }
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Error: $e')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Gunakan fetchProfileAuto() agar otomatis deteksi PPDS/Konsulen
//     return ChangeNotifierProvider(
//       create: (_) => ProfileViewModel()..fetchProfileAuto(),
//       child: Consumer<ProfileViewModel>(
//         builder: (context, vm, _) {
//           if (vm.isLoading || vm.profile == null) {
//             return const Scaffold(
//               body: Center(child: CircularProgressIndicator()),
//             );
//           }

//           final ProfileModel profile = vm.profile!;
//           _applyProfile(profile);

//           return Scaffold(
//             appBar: AppBar(
//               title: const Text(
//                 'EDIT PROFIL',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//               centerTitle: true,
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back),
//                 onPressed: () => Navigator.pop(context),
//               ),
//               backgroundColor: const Color(0xFF003C91),
//             ),
//             body: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Container(
//                     margin: const EdgeInsets.only(bottom: 24),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 12,
//                     ),
//                     decoration: BoxDecoration(
//                       color: primaryBlue,
//                       borderRadius: const BorderRadius.only(
//                         bottomLeft: Radius.circular(24),
//                         bottomRight: Radius.circular(24),
//                       ),
//                     ),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 12),
//                         Stack(
//                           alignment: Alignment.bottomRight,
//                           children: [
//                             CircleAvatar(
//                               radius: 40,
//                               backgroundImage: _avatarProvider(profile),
//                             ),
//                             InkWell(
//                               onTap: _pickAvatar,
//                               child: const CircleAvatar(
//                                 radius: 14,
//                                 backgroundColor: Colors.white,
//                                 child: Icon(
//                                   Icons.edit,
//                                   size: 16,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 12),
//                         Text(
//                           _nameHeader.isEmpty ? '-' : _nameHeader,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14,
//                           ),
//                         ),
//                         Text(
//                           [
//                             _roleHeader,
//                             _majorHeader,
//                           ].where((e) => e.isNotEmpty).join(' '),
//                           style: const TextStyle(color: Colors.white),
//                         ),
//                         const SizedBox(height: 5),
//                         Text(
//                           _universityHeader.isEmpty ? '-' : _universityHeader,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 13,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // form
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Column(
//                       children: [
//                         _buildTextField('Name', _nameC),
//                         _buildTextField('Address', _addressC, maxLines: 3),
//                         _buildTextField('Email', _emailC),
//                         _buildTextField('Phone Number', _phoneC),
//                         const SizedBox(height: 20),
//                         SizedBox(
//                           width: double.infinity,
//                           child: ElevatedButton(
//                             onPressed: () => _save(vm),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFF003C91),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 50,
//                                 vertical: 14,
//                               ),
//                             ),
//                             child:
//                                 vm.isSaving
//                                     ? const CircularProgressIndicator(
//                                       color: Colors.white,
//                                     )
//                                     : const Text('Simpan'),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildTextField(
//     String label,
//     TextEditingController controller, {
//     int maxLines = 1,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
//           const SizedBox(height: 6),
//           TextField(
//             controller: controller,
//             maxLines: maxLines,
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: const Color(0xFFF5FAFF),
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 12,
//                 vertical: 10,
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.blue.shade100),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.blue.shade100),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
