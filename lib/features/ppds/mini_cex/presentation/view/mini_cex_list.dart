// lib/features/ppds/mini_cex/presentation/view/mini_cex_list.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_main.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import 'package:urolog/database/model/epa_assesment/status_log_request_model.dart';

// ViewModel yang kita pakai untuk konsumsi items
import '../../../epa_procedure_log/presentation/view_model/epa_proccedure_log_view_model.dart';

class MiniCexList extends StatelessWidget {
  const MiniCexList({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = StatusLogViewModel();

        // Fetch saat screen ready
        WidgetsBinding.instance.addPostFrameCallback((_) {
          vm.fetch(
            StatusLogRequestModel(
              filterData: true,
              keyName: "category|type",
              keyOperator: "=|=",
              keyValue: "mini-cek-status|mini-cek",
              orderBy: "id",
              orderType: "asc",
            ),
          );
        });

        return vm;
      },
      child: const _MiniCexListBody(),
    );
  }
}

class _MiniCexListBody extends StatelessWidget {
  const _MiniCexListBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StatusLogViewModel>();

    // mapping items dari StatusLogResponseModel -> List<String> untuk CardListViewMain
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
      appBar: CustomAppBar(
        title: 'Mini CEX Log',
        onBackPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: Colors.white,
      body: Container(
        color: Colors.white,
        child:
            vm.isLoading
                // ===== Loading state (tanpa ubah layout lain) =====
                ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        CircularProgressIndicator(),
                        SizedBox(height: 12),
                        Text(
                          'Loading data...',
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                )
                : (items.isEmpty
                    // ===== Empty state =====
                    ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          vm.error?.isNotEmpty == true
                              ? 'Failed to load data:\n${vm.error}'
                              : 'No items available',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                    // ===== Content normal (tetap UI yang sama) =====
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
                              if (index == 0) {
                                nav.toActiveMiniCex("19");
                              } else if (index == 1) {
                                nav.toActiveMiniCex("20");
                              } else if (index == 2) {
                                nav.toActiveMiniCex('21');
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
