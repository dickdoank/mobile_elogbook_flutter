import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardListSection extends StatelessWidget {
  final List<String> items;
  final void Function(int index, String text)? onItemTap;
  final Color Function(int index)? cardColorBuilder;
  final IconData Function(int index)? iconBuilder;
  final Color Function(int index)? iconColorBuilder;
  final Color Function(int index)? iconGradientColorBuilder;

  const CardListSection({
    required this.items,
    this.onItemTap,
    this.cardColorBuilder,
    this.iconBuilder,
    this.iconColorBuilder,
    this.iconGradientColorBuilder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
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

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 5.h),
      itemBuilder: (context, idx) {
        final text = items[idx];
        final icon = iconBuilder != null ? iconBuilder!(idx) : Icons.star;
        final iconColor =
            iconColorBuilder != null ? iconColorBuilder!(idx) : Colors.blue;
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(10.r),
            onTap: () => onItemTap?.call(idx, text),
            child: Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
                side: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
              elevation: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 0.h, horizontal: 0.w),
                child: Row(
                  children: [
                    Container(
                      width: 55.w,
                      height: 68.w,
                      decoration: BoxDecoration(
                        color:
                            cardColorBuilder != null
                                ? cardColorBuilder!(idx)
                                : Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Blurred shadow layer

                            // Gradient icon layer
                            ShaderMask(
                              shaderCallback: (Rect bounds) {
                                return LinearGradient(
                                  colors: [
                                    iconGradientColorBuilder!(idx),
                                    iconColor,
                                  ],
                                  begin: Alignment.bottomLeft,
                                  end: Alignment.topRight,
                                ).createShader(bounds);
                              },
                              child: Icon(icon, color: Colors.white, size: 24),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        softWrap: true,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Icon(
                      Icons.keyboard_arrow_right_outlined,
                      size: 28,
                      color: Colors.grey.shade500,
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
