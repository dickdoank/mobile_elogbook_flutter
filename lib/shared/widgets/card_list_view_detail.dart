import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/gen/colors.gen.dart';

class CardListViewDetail extends StatelessWidget {
  final List<String> leftTexts;
  final void Function(int index, String text)? onItemTap;
  final Color Function(int index)? cardColorBuilder;
  final String status;
  final double bottomPadding;

  const CardListViewDetail({
    required this.leftTexts,
    this.onItemTap,
    this.cardColorBuilder,
    this.status = "active",
    this.bottomPadding = 10,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (leftTexts.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Center(
          child: Text(
            "No items available",
            style: TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ),
      );
    }

    Color _getStatusColor(String status) {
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

    Color _getStatusColorIcon(String status) {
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

    IconData _getStatusIcon(String status) {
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

    String _getStatusText(String status) {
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
      // shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(),
      // Prevent nested scrolling, let parent scroll
      padding: EdgeInsets.only(bottom: bottomPadding),
      itemCount: 3,
      separatorBuilder: (_, __) => SizedBox(height: 1.h),
      itemBuilder: (context, idx) {
        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap:
              onItemTap != null && idx < leftTexts.length
                  ? () => onItemTap!(idx, leftTexts[idx])
                  : null,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade100, width: 1),
            ),
            elevation: 0,
            child: Stack(
              children: [
                // Gradient overlay bottom right
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      width: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _getStatusColor(status),
                            Colors.white.withOpacity(0.0),
                          ],
                          begin: Alignment.bottomRight,
                          end: Alignment.topLeft,
                        ),
                        borderRadius: BorderRadius.only(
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
                          padding: EdgeInsets.all(2),
                          child: Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _getStatusIcon(status),
                                  size: 20.w,
                                  color: _getStatusColorIcon(status),
                                ),
                                Text(
                                  _getStatusText(status),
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
                      // Left: 3 texts in descending order
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            leftTexts.length,
                            (i) => Padding(
                              padding: EdgeInsets.only(
                                bottom: i < leftTexts.length - 1 ? 4 : 0,
                                left: 10,
                              ),
                              child: Text(
                                leftTexts[i],
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Icon(Icons.keyboard_arrow_right_outlined, size: 28),

                      // Action buttons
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
