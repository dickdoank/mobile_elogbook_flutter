import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/shared/widgets/card_detail.dart';
import 'package:urolog/shared/widgets/card_header.dart';

class CardListAccordionDetailSection extends StatefulWidget {
  final List<String> items;
  final List<List<String>> childData;
  const CardListAccordionDetailSection({
    required this.items,
    required this.childData,
    super.key,
  });

  @override
  State<CardListAccordionDetailSection> createState() =>
      _CardListAccordionDetailSectionState();
}

class _CardListAccordionDetailSectionState
    extends State<CardListAccordionDetailSection> {
  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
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
      itemCount: widget.items.length,
      separatorBuilder: (_, __) => SizedBox(height: 6.h),
      itemBuilder: (context, idx) {
        final text = widget.items[idx];
        final isExpanded = expandedIndex == idx;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10.r),
              child: InkWell(
                borderRadius: BorderRadius.circular(10.r),
                onTap: () {
                  setState(() {
                    expandedIndex = isExpanded ? null : idx;
                  });
                },
                child: Card(
                  color: const Color(0xFFFFF1C7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  elevation: 0,
                  child: Padding(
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
                          ),
                        ),
                        SizedBox(width: 12.w),
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white,
                          child: Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_down_outlined
                                : Icons.keyboard_arrow_right_outlined,
                            size: 22,
                            color: const Color(0xFF084287),
                            semanticLabel: 'Menu icon',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (isExpanded)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    widget.childData[idx]
                        .map(
                          (child) => Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 1.0,
                              horizontal: 0.0,
                            ),
                            child: CardDetail(
                              leftTexts: ['Date :', 'Time :', 'Procedure :'],
                            ),
                          ),
                        )
                        .toList(),
              ),
          ],
        );
      },
    );
  }
}
