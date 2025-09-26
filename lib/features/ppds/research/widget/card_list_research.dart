// lib/features/ppds/research/widget/card_list_research.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:urolog/features/ppds/research/model/research_list_response_model.dart';

class CardListResearch extends StatelessWidget {
  final List<ResearchListData> items;
  final void Function(int index, ResearchListData item)? onItemTap;
  final Color Function(int index)? cardColorBuilder;

  const CardListResearch({
    required this.items,
    this.onItemTap,
    this.cardColorBuilder,
    super.key,
  });

  String _formatDate(dynamic rawDate) {
    try {
      if (rawDate == null) return '-';
      if (rawDate is DateTime) {
        return DateFormat('dd-MM-yyyy HH:mm').format(rawDate);
      }
      final parsed = DateTime.tryParse(rawDate.toString());
      if (parsed != null) {
        return DateFormat('dd-MM-yyyy HH:mm').format(parsed);
      }
      return rawDate.toString();
    } catch (_) {
      return rawDate.toString();
    }
  }

  Color stageColor(String? stageRaw) {
    final s = (stageRaw ?? '').toLowerCase().trim();
    switch (s) {
      case 'accepted':
        return Colors.green;
      case 'prosesed':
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

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: const Center(
          child: Text(
            "No items available",
            style: TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ),
      );
    }

    // ✅ Balik urutan biar data terbaru ada di atas
    final displayItems = List<ResearchListData>.from(items.reversed);

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: displayItems.length,
      separatorBuilder: (_, __) => SizedBox(height: 0.h),
      itemBuilder: (context, idx) {
        final item = displayItems[idx];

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
              margin: const EdgeInsets.all(8),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatDate(item.inisiateDate),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.nama,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.konsulenNama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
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
