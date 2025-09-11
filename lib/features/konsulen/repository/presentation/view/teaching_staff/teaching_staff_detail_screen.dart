import 'package:flutter/material.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_response_model.dart';

class TeachingStaffDetailScreen extends StatelessWidget {
  final DataKonsulenResponseTeaching doctor;

  const TeachingStaffDetailScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // biar bg_profile.png kelihatan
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
          onPressed: () => nav.goBack(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Header dengan background image
          // ClipPath(
          // clipper: HeaderClipper(),
          Container(
            width: double.infinity,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(
                top: kToolbarHeight + 55,
                bottom: 55,
              ),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/bg_profile.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage:
                        (doctor.avatar != null && doctor.avatar!.isNotEmpty)
                            ? NetworkImage(doctor.avatar!)
                            : const AssetImage(
                                  'assets/images/default_avatar.png',
                                )
                                as ImageProvider,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    doctor.nama ?? '-',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    doctor.spesialisasi ?? '-',
                    style: const TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          // Detail fields
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProfileField(
                    label: 'University:',
                    value:
                        doctor.universitas?.isNotEmpty == true
                            ? (doctor.universitas!.first.nama ?? '-')
                            : '-',
                  ),
                  _ProfileField(
                    label: 'Hospital:',
                    value:
                        doctor.rumahSakits?.isNotEmpty == true
                            ? (doctor.rumahSakits!.first.nama ?? '-')
                            : '-',
                  ),
                  _ProfileField(label: 'Name:', value: doctor.nama ?? '-'),
                  _ProfileField(
                    label: 'Specialist:',
                    value: doctor.spesialisasi ?? '-',
                  ),
                  _ProfileField(
                    label: 'Date of Birth:',
                    value: doctor.tanggalLahir ?? '-',
                  ),
                  _ProfileField(
                    label: 'Gender:',
                    value: doctor.jenisKelamin ?? '-',
                  ),
                  _ProfileField(label: 'Email:', value: doctor.email ?? '-'),
                  _ProfileField(
                    label: 'Phone Number:',
                    value: doctor.noHp ?? '-',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension on DataKonsulenResponseTeaching {
  get tanggalLahir => null;

  get jenisKelamin => null;

  get email => null;

  get noHp => null;
}

// Komponen field detail
class _ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(value, style: const TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }
}

// ClipPath biar header bawah melengkung
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
