import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardListSection extends StatelessWidget {
  final List<String> items;
  final void Function(int index, String text)? onItemTap;
  final Color Function(int index)? cardColorBuilder;

  const CardListSection({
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
                      : const Color(0xFFFFF1C7),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
              elevation: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 18.w),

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
                    CircleAvatar(
                      radius: 18, // adjust as needed
                      backgroundColor: Colors.white, // match your design
                      child: const Icon(
                        Icons.keyboard_arrow_right_outlined,
                        size: 22,
                        color: Color(0xFF084287),
                        semanticLabel: 'Menu icon',
                      ),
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
