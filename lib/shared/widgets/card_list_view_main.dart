import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/gen/assets.gen.dart';

class CardListViewMain extends StatelessWidget {
  final List<String> items;
  final void Function(int index, String text)? onItemTap;
  final Color Function(int index)? cardColorBuilder;

  const CardListViewMain({
    required this.items,
    this.onItemTap,
    this.cardColorBuilder,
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
      // Prevent nested scrolling, let parent scroll
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 6.h),
      itemBuilder: (context, idx) {
        final text = items[idx];
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(10.r),
            onTap: () => onItemTap?.call(idx, text),
            child: Card(
              color:
                  cardColorBuilder != null
                      ? cardColorBuilder!(idx)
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
                        baseColor: Colors.white.withValues(alpha: 0.6),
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
                        Expanded(
                          child: Text(
                            text,
                            style: TextStyle(
                              fontSize: 12,
                              color: const Color(0xFF084287),
                            ),
                            softWrap: true,
                            // maxLines: 2, // optionally set max lines if you want, or remove for unlimited
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Icon(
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
