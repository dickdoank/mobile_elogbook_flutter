import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/gen/assets.gen.dart';

class CardListViewMain extends StatefulWidget {
  final List<String> items;
  final void Function(int index, String text)? onItemTap;
  final Color Function(int index)? cardColorBuilder;

  /// Tampilkan jam realtime di sisi kanan (default: true)
  final bool showRealtimeClock;

  const CardListViewMain({
    required this.items,
    this.onItemTap,
    this.cardColorBuilder,
    this.showRealtimeClock = true,
    super.key,
  });

  @override
  State<CardListViewMain> createState() => _CardListViewMainState();
}

class _CardListViewMainState extends State<CardListViewMain> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    // update setiap detik
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _formatNow(DateTime dt) {
    // contoh: 14:23:05
    return DateFormat('HH:mm:ss').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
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

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // biar parent yang scroll
      itemCount: widget.items.length,
      separatorBuilder: (_, __) => SizedBox(height: 6.h),
      itemBuilder: (context, idx) {
        final text = widget.items[idx];

        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(10.r),
            onTap: () => widget.onItemTap?.call(idx, text),
            child: Card(
              color:
                  widget.cardColorBuilder != null
                      ? widget.cardColorBuilder!(idx)
                      : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              elevation: 0,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: SizedBox(
                      child: Shimmer.fromColors(
                        baseColor: Colors.white.withOpacity(0.6),
                        highlightColor: Colors.white,
                        child: Opacity(
                          opacity: 1,
                          child: Image.asset(
                            Assets.images.backgroundListview.path,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 16.h,
                      horizontal: 18.w,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Teks kiri
                        Expanded(
                          child: Text(
                            text,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF084287),
                            ),
                            softWrap: true,
                          ),
                        ),

                        SizedBox(width: 12.w),

                        // Jam realtime (opsional)
                        if (widget.showRealtimeClock) ...[
                          Text(
                            _formatNow(_now),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: Colors.grey[700],
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          SizedBox(width: 10.w),
                        ],

                        const Icon(
                          Icons.keyboard_arrow_right_outlined,
                          size: 22,
                          semanticLabel: 'Menu icon',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
