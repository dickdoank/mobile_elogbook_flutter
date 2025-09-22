import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/features/konsulen/repository/model/model_view_teaching_stafff.dart';
import 'package:urolog/features/konsulen/repository/model/teaching_staff_request.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';
import 'package:urolog/utils/di.dart';

import '../../../../../../../app/router/config/route_extention.dart';

class TeachingStaffScreenKonsulen extends StatefulWidget {
  const TeachingStaffScreenKonsulen({super.key});

  @override
  State<TeachingStaffScreenKonsulen> createState() =>
      _TeachingStaffScreenKonsulenState();
}

class _TeachingStaffScreenKonsulenState
    extends State<TeachingStaffScreenKonsulen> {
  int? _konsulenRsId;

  @override
  void initState() {
    super.initState();
    _konsulenRsId = appData.read(kKeyKonsulenRsId);

    if (_konsulenRsId == null) {
      print("⚠️ _konsulenRsId NULL - kemungkinan login bukan sebagai konsulen");
    } else {
      print("✅ _konsulenRsId berhasil ditemukan: $_konsulenRsId");
    }

    Future.microtask(() {
      final doctorVM = Provider.of<ModelViewTeachingStafff>(
        context,
        listen: false,
      );
      if (_konsulenRsId != null) {
        doctorVM.fetchTeachingStaff(
          TeachingStaffRequest(
            usePaginator: true,
            getDataLengthPagitor: 10,
            orderBy: "nama",
            orderType: "asc",
            page: 1,
            filterData: true,
            keyName: "rumahSakits.id",
            keyOperator: "=|like",
            keyValue: _konsulenRsId.toString(),
            keyLogic: "and|and",
            showRelatedData: true,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final doctorVM = Provider.of<ModelViewTeachingStafff>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Teaching Staff',
        onBackPressed: () {
          nav.toRepositoryKonsulen();
        },
      ),
      body:
          doctorVM.isLoading
              ? const Center(child: CircularProgressIndicator())
              : doctorVM.errorMessage.isNotEmpty
              ? Center(child: Text(doctorVM.errorMessage))
              : Column(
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            color: const Color(0xFFFFF3C0),
                            child: ListTile(
                              onTap: () {
                                nav.toTeachingStaffDetail(doctor: doctor);
                              },
                              contentPadding: const EdgeInsets.all(16),
                              leading: CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.grey.shade300,
                                backgroundImage:
                                    (doctor.avatar != null &&
                                            doctor.avatar!.isNotEmpty)
                                        ? NetworkImage(doctor.avatar!)
                                        : null,
                                child:
                                    (doctor.avatar == null ||
                                            doctor.avatar!.isEmpty)
                                        ? const Icon(
                                          Icons.person,
                                          color: Colors.white,
                                        )
                                        : null,
                              ),
                              title: Text(
                                doctor.nama ?? '-',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(doctor.spesialisasi ?? '-'),
                                  const SizedBox(height: 4),
                                  Text(
                                    doctor.rumahSakits?.isNotEmpty == true
                                        ? doctor.rumahSakits!.first.nama ?? ''
                                        : '-',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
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
}
