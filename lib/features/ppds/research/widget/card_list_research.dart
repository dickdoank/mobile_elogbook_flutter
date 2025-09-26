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

  /// Parse tanggal ke DateTime untuk sorting.
  /// - Support DateTime langsung
  /// - Support string ISO atau `'yyyy-MM-dd HH:mm:ss'`
  /// - Fallback ke epoch(0) jika gagal
  DateTime _toDate(dynamic raw) {
    try {
      if (raw == null) return DateTime.fromMillisecondsSinceEpoch(0);
      if (raw is DateTime) return raw;

      final s = raw.toString().trim();
      if (s.isEmpty) return DateTime.fromMillisecondsSinceEpoch(0);

      // Coba ISO dulu
      final iso = DateTime.tryParse(s);
      if (iso != null) return iso;

      // Coba format khas BE: 2025-09-26 10:42:44
      try {
        return DateFormat('yyyy-MM-dd HH:mm:ss').parse(s, true).toLocal();
      } catch (_) {
        // Coba tanpa second
        try {
          return DateFormat('yyyy-MM-dd HH:mm').parse(s, true).toLocal();
        } catch (_) {
          // Coba dengan slash (jaga-jaga)
          return DateFormat('dd/MM/yyyy HH:mm').parse(s, true).toLocal();
        }
      }
    } catch (_) {
      return DateTime.fromMillisecondsSinceEpoch(0);
    }
  }

  /// Format untuk tampilan kartu (tanpa millisecond).
  String _formatDate(dynamic rawDate) {
    final dt = _toDate(rawDate);
    return DateFormat('dd-MM-yyyy HH:mm').format(dt);
  }

  Color stageColor(String? stageRaw) {
    final s = (stageRaw ?? '').toLowerCase().trim();
    switch (s) {
      case 'accepted':
        return Colors.green;
      case 'prosesed': // sesuai ejaan BE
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

    // ✅ Urutkan DESC by tanggal (terbaru paling atas)
    final displayItems = List<ResearchListData>.from(items)..sort(
      (a, b) => _toDate(b.inisiateDate).compareTo(_toDate(a.inisiateDate)),
    );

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
