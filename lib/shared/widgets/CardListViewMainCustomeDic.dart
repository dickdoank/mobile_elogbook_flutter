import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:urolog/gen/assets.gen.dart';

class CardListViewMainCustomeDic extends StatelessWidget {
  final List<CardListItem> items;
  final void Function(CardListItem item)? onItemTap;
  final Color Function(CardListItem item)? cardColorBuilder;

  const CardListViewMainCustomeDic({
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
        child: const Center(
          child: Text(
            "No items available",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: 6.h),
      itemBuilder: (context, idx) {
        final item = items[idx];
        return Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
          child: InkWell(
            borderRadius: BorderRadius.circular(10.r),
            onTap: () => onItemTap?.call(item),
            child: Card(
              color:
                  cardColorBuilder != null
                      ? cardColorBuilder!(item)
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
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF084287),
                                  fontWeight: FontWeight.w600,
                                ),
                                softWrap: true,
                              ),
                              if (item.subtitle != null &&
                                  item.subtitle!.isNotEmpty) ...[
                                SizedBox(height: 4.h),
                                Text(
                                  item.subtitle!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                  softWrap: true,
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(width: 12.w),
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

class CardListItem {
  final String title;
  final String? subtitle;
  final String? status; // optional: untuk mapping warna/icon
  final dynamic raw;
  final int? id; // untuk passing data mentah jika perlu
  final String? avatar;

  CardListItem({
    required this.title,
    this.subtitle,
    this.status,
    this.raw,
    this.id,
    this.avatar,
  });
}
