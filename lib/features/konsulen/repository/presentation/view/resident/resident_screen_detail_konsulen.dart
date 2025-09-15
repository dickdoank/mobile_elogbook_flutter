import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/repository/model/resident/resident_response_model_konsulen.dart';

class ResidentScreenDetailKonsulen extends StatelessWidget {
  final ResidentData doctor;

  const ResidentScreenDetailKonsulen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final heroTag = doctor.nim ?? doctor.nama ?? "hero_detail";

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        toolbarHeight: 35,
        titleSpacing: 20,
        title: const Text("Resident", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Header dengan background image
          Container(
            width: double.infinity,
            height: 280,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg_profile.png"),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 70),
                Hero(
                  tag: heroTag,
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: _getAvatarImage(doctor.avatar),
                    onBackgroundImageError: (_, __) {
                      // kalau gagal load image network → tetap pakai asset
                    },
                    child:
                        (doctor.avatar == null || doctor.avatar!.isEmpty)
                            ? const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.grey,
                            )
                            : null,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  doctor.nama ?? "-",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  doctor.jurusan ?? "",
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Detail Info
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildInfoField("Name:", doctor.nama ?? "-"),
                _buildInfoField("Address:", doctor.alamat ?? "-"),
                _buildInfoField("Email:", "-"),
                _buildInfoField("Phone Number:", doctor.noTelp ?? "-"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Helper fallback avatar
  static ImageProvider _getAvatarImage(String? url) {
    if (url != null && url.isNotEmpty) {
      return NetworkImage(url);
    }
    return const AssetImage("assets/images/avatar_placeholder.png");
  }

  Widget _buildInfoField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Text(value, style: const TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
