// lib/features/ppds/mini_cex/presentation/view/active_minicex_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/shared/widgets/card_list_view_detail.dart';
import 'package:urolog/shared/widgets/custom_app_bar.dart';

import 'package:urolog/database/model/mini_cex/exam_index_request_model.dart';
import '../../../../../utils/di.dart';
import '../view_model/mini_cex_list_view_model.dart';

class ActiveMinicexList extends StatefulWidget {
  /// BE statusId:
  /// - "21" → Completed
  /// - "22" → Rejected
  /// - lainnya → Active
  final String statusId;
  const ActiveMinicexList({super.key, required this.statusId});

  @override
  State<ActiveMinicexList> createState() => _ActiveMinicexListState();
}

class _ActiveMinicexListState extends State<ActiveMinicexList> {
  String _titleByStatus(String s) {
    switch (s) {
      case '19':
        return 'Active Mini CEX';
      case '20':
        return 'Completed Mini CEX';
      case '21':
        return 'Rejected Mini CEX';
      default:
        return 'Mini CEX';
    }
  }

  String _statusLabel(String s) {
    switch (s) {
      case '21':
        return 'completed';
      case '22':
        return 'rejected';
      default:
        return 'active';
    }
  }

  String _fmtDateTime(DateTime? dt) {
    if (dt == null) return '-';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(dt.day)}-${two(dt.month)}-${dt.year} ${two(dt.hour)}:${two(dt.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    // Tambahkan helper ini di dalam _ActiveMinicexListState
    DateTime? parseDateTimeStr(String? s) {
      if (s == null || s.trim().isEmpty) return null;
      // Coba langsung ISO
      try {
        return DateTime.parse(s);
      } catch (_) {}
      // Coba format umum "yyyy-MM-dd HH:mm" → tambahkan :00 detik
      try {
        return DateTime.parse('$s:00');
      } catch (_) {}
      return null;
    }

    return ChangeNotifierProvider(
      create: (_) => MiniCexListViewModel(),
      child: Builder(
        builder: (context) {
          final vm = context.watch<MiniCexListViewModel>();
          void openDetailByStatus(String slug) {
            switch (slug) {
              case '21':
                nav.toFiledMiniCex(
                  slug: vm.examIndex?.data.first.slug ?? '',
                ); // completed detail
                break;
              case '22':
                nav.toFiledMiniCex(
                  slug: vm.examIndex?.data.first.slug ?? '',
                ); // rejected detail
                break;
              default:
                nav.toFiledMiniCex(
                  slug: vm.examIndex?.data.first.slug ?? '',
                ); // active detail
            }
          }

          WidgetsBinding.instance.addPostFrameCallback((_) async {
            if (vm.examIndex != null || vm.isLoading) return;
            final dynamic stored = await appData.read('kKeyMahasiswaID');
            final int? mahasiswaId =
                (stored is int) ? stored : int.tryParse('$stored');
            final req = ExamIndexRequestModel(
              usePaginator: false,
              getDataLengthPagitor: 999,
              orderBy: "id",
              orderType: "asc",
              page: 1,
              filterData: true,
              keyName: "mahasiswa_id|status.id",
              keyOperator: "=|=",
              keyValue: "$mahasiswaId|${widget.statusId}",
              keyLogic: "and",
              showRelatedData: true,
              additionalRelations: const [
                "levelOfComplexity.rate",
                "satisfying.rate",
                "mahasiswa",
              ],
              excludedRelations: const ["pelatihanMahasiswa"],
              flattenKeys: const [
                "mahasiswa.nama:agent_of_change_name",
                "konsulen.nama",
              ],
            );

            await vm.initMiniCexMasters(
              loadPatientTypes: false,
              loadFocusExam: false,
              loadLocation: false,
              loadComplexity: false,
              examIndexReq: req,
            );
          });

          final loading = vm.isLoading && vm.examIndex == null;
          final items = vm.examIndex?.data ?? const [];
          final error = vm.error;

          return Scaffold(
            appBar: CustomAppBar(
              title: _titleByStatus(widget.statusId),
              onBackPressed: () => Navigator.of(context).pop(),
            ),
            backgroundColor: Colors.white,
            body: Container(
              color: Colors.white,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: Builder(
                      builder: (_) {
                        if (loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (error != null && items.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                error,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          );
                        }
                        if (items.isEmpty) {
                          return const Center(
                            child: Text('No items available'),
                          );
                        }

                        return CardListViewDetail(
                          status: _statusLabel(widget.statusId),
                          bottomPadding: MediaQuery.of(context).size.height / 4,
                          itemCount: items.length,
                          leftTexts: const ['', '', ''],
                          leftTextsBuilder: (i) {
                            final row = items[i];

                            // Sesuaikan mapping dengan model kamu:
                            final DateTime? dt =
                                row.estimateTanggalWaktuDilakukan ??
                                parseDateTimeStr(row.tanggalWaktuDilakukan);

                            final examName = row.namaUjian ?? 'EXAM ATTEMPT';
                            final konsulenName =
                                (row.konsulen?.nama ?? '').isEmpty
                                    ? '-'
                                    : 'dr. ${row.konsulen!.nama}';

                            return [_fmtDateTime(dt), examName, konsulenName];
                          },
                          onItemTap:
                              (_, _) => openDetailByStatus(widget.statusId),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
