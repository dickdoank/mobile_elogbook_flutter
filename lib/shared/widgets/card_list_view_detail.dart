import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/gen/colors.gen.dart';

class CardListViewDetail extends StatelessWidget {
  /// Untuk satu kartu (legacy). Jika kamu pakai banyak kartu, gunakan [itemCount] + [leftTextsBuilder].
  final List<String> leftTexts;

  /// Dipanggil saat tile ditekan.
  final void Function(int index, String text)? onItemTap;

  /// Opsional pewarnaan kartu per index (kalau perlu).
  final Color Function(int index)? cardColorBuilder;

  /// Status badge di kiri (active/completed/rejected/expired)
  final String status;

  /// Padding bawah list.
  final double bottomPadding;

  /// JUMLAH item dari BE. Default 1 (agar compatible pemakaian lama).
  final int itemCount;

  /// Builder untuk mengisi teks kiri per index.
  /// Kalau null, semua item pakai [leftTexts] yang sama.
  final List<String> Function(int index)? leftTextsBuilder;

  const CardListViewDetail({
    super.key,
    required this.leftTexts,
    this.onItemTap,
    this.cardColorBuilder,
    this.status = "active",
    this.bottomPadding = 10,
    this.itemCount = 1,
    this.leftTextsBuilder,
  });

  @override
  Widget build(BuildContext context) {
    // Kalau No items available sama sekali, tampilkan placeholder
    final effectiveCount = itemCount <= 0 ? 0 : itemCount;
    if (effectiveCount == 0 &&
        (leftTextsBuilder == null && leftTexts.isEmpty)) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: const Center(
          child: Text(
            "No items available",
            style: TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ),
      );
    }

    Color getStatusColor(String status) {
      switch (status) {
        case 'active':
          return AppColors.mainYellowColor;
        case 'completed':
          return Colors.green.shade100;
        case 'rejected':
          return Colors.red.shade100;
        case 'expired':
          return Colors.grey.shade400;
        default:
          return Colors.grey.shade200;
      }
    }

    Color getStatusColorIcon(String status) {
      switch (status) {
        case 'active':
          return Colors.deepOrange.shade300;
        case 'completed':
          return Colors.green.shade300;
        case 'rejected':
          return Colors.red.shade300;
        case 'expired':
          return Colors.grey.shade300;
        default:
          return Colors.deepOrange.shade300;
      }
    }

    IconData getStatusIcon(String status) {
      switch (status) {
        case 'active':
          return Icons.timer_outlined;
        case 'completed':
          return Icons.check_circle_outline;
        case 'rejected':
          return Icons.close_outlined;
        case 'expired':
          return Icons.hourglass_bottom_outlined;
        default:
          return Icons.timer_outlined;
      }
    }

    String getStatusText(String status) {
      switch (status) {
        case 'active':
          return 'Pending';
        case 'completed':
          return 'Assessed';
        case 'rejected':
          return 'Rejected';
        case 'expired':
          return 'Expired';
        default:
          return 'Pending';
      }
    }

    return ListView.separated(
      // shrinkWrap / physics bisa disesuaikan dari parent
      padding: EdgeInsets.only(bottom: bottomPadding),
      itemCount: effectiveCount == 0 ? 1 : effectiveCount,
      separatorBuilder: (_, __) => SizedBox(height: 1.h),
      itemBuilder: (context, idx) {
        // === NEW: tampilkan data terbaru di paling atas ===
        final reversedIndex =
            (effectiveCount == 0) ? 0 : (effectiveCount - 1) - idx;

        final rowTexts =
            (leftTextsBuilder != null)
                ? leftTextsBuilder!(reversedIndex)
                : leftTexts;

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap:
              onItemTap != null && rowTexts.isNotEmpty
                  ? () => onItemTap!(reversedIndex, rowTexts.last)
                  : null,
          child: Card(
            color:
                cardColorBuilder != null
                    ? cardColorBuilder!(reversedIndex)
                    : null,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade100, width: 1),
            ),
            elevation: 0,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      width: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            getStatusColor(status),
                            // biarkan sesuai kode asalmu; jika perlu, ganti ke withOpacity(0.0)
                            Colors.white.withValues(alpha: 0.0),
                          ],
                          begin: Alignment.bottomRight,
                          end: Alignment.topLeft,
                        ),
                        borderRadius: const BorderRadius.only(
                          bottomRight: Radius.circular(12),
                          topLeft: Radius.circular(0),
                          topRight: Radius.circular(12),
                          bottomLeft: Radius.circular(0),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 55.w,
                        height: 68.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  getStatusIcon(status),
                                  size: 20.w,
                                  color: getStatusColorIcon(status),
                                ),
                                Text(
                                  getStatusText(status),
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Left texts
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(
                            rowTexts.length,
                            (i) => Padding(
                              padding: EdgeInsets.only(
                                bottom: i < rowTexts.length - 1 ? 4 : 0,
                                left: 10,
                              ),
                              child: Text(
                                rowTexts[i],
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      const Icon(Icons.keyboard_arrow_right_outlined, size: 28),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
