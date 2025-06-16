import 'package:flutter/material.dart';

import '../../../../app/router/config/route_extention.dart';
class TeachingStaffDetailScreen extends StatelessWidget {
  const TeachingStaffDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          onPressed: () => nav.toTeachingStaff(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Profile Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24),
            color: const Color(0xFF0A4283),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                    'https://static.vecteezy.com/system/resources/thumbnails/026/375/249/small/ai-generative-portrait-of-confident-male-doctor-in-white-coat-and-stethoscope-standing-with-arms-crossed-and-looking-at-camera-photo.jpg', // Replace with your actual image URL
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'dr. Sanjaya Sp.U (K)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const Text(
                  'Spesialis Urologi',
                  style: TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),

          // Profile Fields
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  ProfileField(label: 'University:', value: 'Universitas Indonesia'),
                  ProfileField(label: 'Hospital:', value: 'Rumah Sakit Bhayangkara'),
                  ProfileField(label: 'Name', value: 'Sanjaya'),
                  ProfileField(label: 'Specialist', value: 'Urologi'),
                  ProfileField(label: 'Date of Birth', value: '29 Februari 1989'),
                  ProfileField(label: 'Gender', value: 'Pria'),
                  ProfileField(label: 'Email', value: 'sanjaya@ui.ac.id'),
                  ProfileField(label: 'Phone Number', value: '+62 81288137369'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const ProfileField({
    super.key,
    required this.label,
    required this.value,
  });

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
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: const Color(0xFFF5F9FC),
            ),
          ),
        ],
      ),
    );
  }
}