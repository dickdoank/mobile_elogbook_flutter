import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart';
import 'package:urolog/shared/widgets/card_list_view_main.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import 'package:urolog/database/model/epa_assesment/status_log_request_model.dart';

// lib/features/konsulen/epa_assessment/presentation/view/epa_procedure_log_konsulen.dart

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

/// ---------------- MODEL DUMMY UNTUK EXPAND 1 & 2 ----------------
class Mahasiswa {
  final String nama;
  final List<Praktik> praktiks;

  Mahasiswa({required this.nama, required this.praktiks});
}

class Praktik {
  final String judul;
  final String tanggal;

  Praktik({required this.judul, required this.tanggal});
}

/// Data hardcode expand 1 & 2
final List<Mahasiswa> dummyMahasiswa = [
  Mahasiswa(
    nama: "Mahasiswa A",
    praktiks: [
      Praktik(judul: "Praktik Bedah Minor", tanggal: "2025-09-01"),
      Praktik(judul: "Praktik Urologi", tanggal: "2025-09-02"),
    ],
  ),
  Mahasiswa(
    nama: "Mahasiswa B",
    praktiks: [
      Praktik(judul: "Praktik Radiologi", tanggal: "2025-09-01"),
      Praktik(judul: "Praktik CT Scan", tanggal: "2025-09-02"),
    ],
  ),
];

/// ---------------- MAIN SCREEN ----------------
class EpaProcedureLogKonsulen extends StatelessWidget {
  const EpaProcedureLogKonsulen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = StatusLogViewModelKonsulen();

        WidgetsBinding.instance.addPostFrameCallback((_) {
          vm.fetch(
            StatusLogRequestModelKonsulen(
              filterData: true,
              keyName: "category|type",
              keyOperator: "=|=",
              keyValue: "Log Praktik|Praktik",
              orderBy: "id",
              orderType: "asc",
            ),
          );
        });

        return vm;
      },
      child: const _EpaProcedureLogBody(),
    );
  }
}

class _EpaProcedureLogBody extends StatelessWidget {
  const _EpaProcedureLogBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StatusLogViewModelKonsulen>();

    final items =
        vm.response.data?.map((e) {
          final name = e.name?.trim();
          if (name != null && name.isNotEmpty) return name;
          final t = e.type?.trim() ?? '';
          final c = e.category?.trim() ?? '';
          final combined = [t, c].where((s) => s.isNotEmpty).join(' - ');
          return combined.isEmpty ? '-' : combined;
        }).toList() ??
            const <String>[];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'EPA Procedure Log',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : (items.isEmpty
          ? const Center(child: Text('Tidak ada data untuk ditampilkan'))
          : ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final mainTitle = items[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            elevation: 2,
            child: ExpansionTile(
              title: Text(
                mainTitle,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              children: dummyMahasiswa.map((mhs) {
                return ExpansionTile(
                  title: Text(
                    mhs.nama,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                  children: mhs.praktiks.map((praktik) {
                    return ListTile(
                      title: Text(praktik.judul),
                      subtitle: Text(praktik.tanggal),
                      onTap: () {
                        log("Klik praktik: ${praktik.judul}");
                      },
                    );
                  }).toList(),
                );
              }).toList(),
            ),
          );
        },
      )),
    );
  }
}


/*
// lib/features/ppds/epa_procedure_log/presentation/view/epa_procedure_log.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/database/model/epa_assesment/status_log_request_model_konsulen.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/status_log_view_model_konsulen.dart';
import 'package:urolog/shared/widgets/card_list_view_main.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import 'package:urolog/database/model/epa_assesment/status_log_request_model.dart';


class EpaProcedureLogKonsulen extends StatelessWidget {
  const EpaProcedureLogKonsulen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = StatusLogViewModelKonsulen();

        WidgetsBinding.instance.addPostFrameCallback((_) {
          vm.fetch(
            StatusLogRequestModelKonsulen(
              filterData: true,
              keyName: "category|type",
              keyOperator: "=|=",
              keyValue: "Log Praktik|Praktik",
              orderBy: "id",
              orderType: "asc",
            ),
          );
        });

        return vm;
      },
      child: const _EpaProcedureLogBody(),
    );
  }
}

class _EpaProcedureLogBody extends StatelessWidget {
  const _EpaProcedureLogBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StatusLogViewModelKonsulen>();

    // Ambil list item dari response -> dijadikan List<String> untuk CardListViewMain
    final items =
        vm.response.data?.map((e) {
          // prioritas nama; kalau null fallback ke "type - category" atau "-"
          final name = e.name?.trim();
          if (name != null && name.isNotEmpty) return name;
          final t = e.type?.trim() ?? '';
          final c = e.category?.trim() ?? '';
          final combined = [t, c].where((s) => s.isNotEmpty).join(' - ');
          return combined.isEmpty ? '-' : combined;
        }).toList() ??
            const <String>[];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'EPA Procedure Log',
        onBackPressed: () => Navigator.of(context).pop(),
      ),

      body: Container(
        color: Colors.white,
        child:
        vm.isLoading
            ? const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          ),
        )
            : (items.isEmpty
            ? const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('Tidak ada data untuk ditampilkan'),
          ),
        )
            : SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 0.h,
          ),
          child: Column(
            children: [
              CardListViewMain(
                items: items,
                cardColorBuilder: (index) {
                  // tetap mempertahankan logika warna aslinya
                  if (index == 0) {
                    return const Color(0xFFFFF1C7);
                  } else if (index == 1) {
                    return const Color(0xFFBCDDFF);
                  } else if (index == 2) {
                    return const Color(0xFFE3E5E7);
                  } else {
                    return const Color(0xFFE3E5E7);
                  }
                },
                onItemTap: (index, text) {
                  log('Tapped on $text at index $index');

                  // pertahankan navigasi lama
                  if (index == 0) {
                    // nav.toEpaActiveAssessment();
                  } else if (index == 1) {
                    // nav.toCompletedAssessment();
                  } else if (index == 2) {
                    // nav.toExpiredAssessment();
                  }
                },
              ),
            ],
          ),
        )),
      ),
    );
  }
}

*/
