
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:urolog/features/konsulen/repository/model/resident/model_view_resident_repository.dart';

import '../../../../../app/router/config/route_extention.dart';
import '../../../../../gen/assets.gen.dart';

class ResidentRepositoryScreen extends StatelessWidget {
  const ResidentRepositoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final doctorVM = Provider.of<ModelViewResidentRepository>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Resident'),
        leading: IconButton(
          icon: SvgPicture.asset(Assets.icons.backNavigator),
          onPressed: () {
            nav.toRepositoryKonsulen();
          },
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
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
          Expanded(
            child: ListView.builder(
              itemCount: doctorVM.doctors.length,
              itemBuilder: (context, index) {
                final doctor = doctorVM.doctors[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: const Color(0xFFBCDDFF),
                    child: ListTile(
                      onTap: () {
                        if (index == 0) {
                          // nav.toTeachingStaffDetail();
                        } else if (index == 1) {
                          // nav.toEpaActiveAssessment();
                        } else if (index == 2) {
                          // nav.toEpaActiveAssessment();
                        }
                      },
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(doctor.imageUrl),
                      ),
                      title: Text(
                        doctor.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(doctor.title),
                          const SizedBox(height: 4),
                          Text(
                            doctor.hospital,
                            style: const TextStyle(fontWeight: FontWeight.bold),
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
}