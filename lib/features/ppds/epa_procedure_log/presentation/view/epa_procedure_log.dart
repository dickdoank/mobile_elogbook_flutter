// lib/features/ppds/epa_procedure_log/presentation/view/epa_procedure_log.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_main.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import 'package:urolog/database/model/epa_assesment/status_log_request_model.dart';

import '../view_model/epa_proccedure_log_view_model.dart';

class EpaProcedureLog extends StatelessWidget {
  const EpaProcedureLog({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = StatusLogViewModel();

        WidgetsBinding.instance.addPostFrameCallback((_) {
          vm.fetch(
            StatusLogRequestModel(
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
    final vm = context.watch<StatusLogViewModel>();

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

                              // map index -> statusId
                              String statusId;
                              if (index == 0) {
                                statusId = "3"; // Active
                                nav.toPendingProcedureLog(statusId);
                              } else if (index == 1) {
                                statusId = "7"; // Completed
                                nav.toAcceptProcedurLog(statusId);
                              } else if (index == 2) {
                                statusId = "8"; // Expired
                                nav.toRejectProcedureLog(statusId);
                              } else if (index == 3) {
                                statusId = "9";
                                nav.toExpiredProcedurLog(statusId);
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
