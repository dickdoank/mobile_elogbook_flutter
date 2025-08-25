import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';

class CardListResearch extends StatelessWidget {
  final List<ResearchListData> items;
  final void Function(int index, ResearchListData item)? onItemTap;
  final Color Function(int index)? cardColorBuilder;

  // Warna chip berdasar "stage" (Accepted / Prosesed)
  Color stageColor(String? stageRaw) {
    final s = (stageRaw ?? '').toLowerCase().trim();
    switch (s) {
      case 'accepted':
        return Colors.green;
      case 'prosesed': // ejaan dari BE
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData stageIcon(String? stageRaw) {
    final s = (stageRaw ?? '').toLowerCase().trim();
    switch (s) {
      case 'accepted':
        return Icons.check_circle;
      case 'prosesed':
        return Icons.hourglass_top;
      default:
        return Icons.info_outline;
    }
  }

  // Label human-readable untuk status
  String statusLabel(String? statusRaw) {
    final s = (statusRaw ?? '').trim();
    // BE sudah kirim string yang siap tampil, tapi kalau mau normalisasi:
    switch (s) {
      case 'Conceptualization/Protocol':
        return 'Conceptualization/Protocol';
      case 'Finalization / Review':
        return 'Finalization / Review';
      default:
        return s.isEmpty ? '-' : s;
    }
  }

  // Label untuk stage
  String stageLabel(String? stageRaw) {
    final s = (stageRaw ?? '').trim();
    switch (s) {
      case 'Accepted':
        return 'Accepted';
      case 'Prosesed':
        return 'Prosesed';
      default:
        return s.isEmpty ? '-' : s;
    }
  }

  const CardListResearch({
    required this.items,
    this.onItemTap,
    this.cardColorBuilder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: Center(
          child: Text(
            "No items available",
            style: TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 0.h),
      itemBuilder: (context, idx) {
        final item = items[idx];

        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(16.r),
            onTap: () => onItemTap?.call(idx, item),
            child: Card(
              color: Colors.grey.shade50,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  style: BorderStyle.solid,
                  width: 1,
                  color: Colors.grey.shade300,
                ),
              ),
              margin: EdgeInsets.all(8),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.inisiateDate.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      item.nama,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      item.konsulenNama,
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          constraints: const BoxConstraints(minWidth: 160),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: stageColor(
                                item.latestHistoryStageStatusName,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: stageColor(
                              item.latestHistoryStageStatusName,
                            ).withOpacity(0.1),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                stageIcon(item.latestHistoryStageStatusName),
                                color: stageColor(
                                  item.latestHistoryStageStatusName,
                                ),
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                // tampilkan label stage (Accepted/Prosesed)
                                stageLabel(item.latestHistoryStageStatusName),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: stageColor(
                                    item.latestHistoryStageStatusName,
                                  ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                // TODO: Edit
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () {
                                // TODO: Delete
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
