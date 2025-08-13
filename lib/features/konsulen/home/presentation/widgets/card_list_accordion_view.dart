import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/features/konsulen/epa_assessment/presentation/view_model/child_item.dart';
import 'package:urolog/shared/widgets/card_detail.dart';
import 'package:urolog/shared/widgets/card_header.dart';

class CardListAccordionSection extends StatefulWidget {
  final List<String> items;
  final List<List<ChildItem>> childData;
  const CardListAccordionSection({
    required this.items,
    required this.childData,
    super.key,
  });

  @override
  State<CardListAccordionSection> createState() =>
      _CardListAccordionSectionState();
}

class _CardListAccordionSectionState extends State<CardListAccordionSection> {
  int? expandedIndex;
  // For each card, track which child is expanded (null if none)
  final Map<int, int?> expandedChildIndex = {};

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

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.items.length,
          separatorBuilder: (_, __) => SizedBox(height: 6.h),
          itemBuilder: (context, idx) {
            final text = widget.items[idx];
            final isExpanded = expandedIndex == idx;
            final children = widget.childData[idx];
            final expandedChild = expandedChildIndex[idx];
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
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
                            if (isExpanded)
                              Padding(
                                padding: EdgeInsets.only(top: 12.h),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight: 300.h, // Adjust as needed
                                  ),
                                  child: Scrollbar(
                                    thumbVisibility: true,
                                    child: SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: List.generate(children.length, (
                                          childIdx,
                                        ) {
                                          final child = children[childIdx];
                                          final isChildExpanded =
                                              expandedChild == childIdx;
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  setState(() {
                                                    expandedChildIndex[idx] =
                                                        isChildExpanded
                                                            ? null
                                                            : childIdx;
                                                  });
                                                },
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: CardHeader(
                                                        profileImage:
                                                            Icons.home,
                                                        name: "Name",
                                                        position:
                                                            "PPDS Urologi",
                                                        semester: "4",
                                                        university:
                                                            "University Name",
                                                        notificationIconData:
                                                            Icons.notifications,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (isChildExpanded)
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                    top: 4.h,
                                                    bottom: 8.h,
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children:
                                                        child.detailChildData
                                                            .map(
                                                              (
                                                                detail,
                                                              ) => Padding(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          0.0,
                                                                      horizontal:
                                                                          0.0,
                                                                    ),
                                                                child: CardDetail(
                                                                  leftTexts: [
                                                                    'Date :',
                                                                    'Time :',
                                                                    'Procedure :',
                                                                  ],
                                                                ),
                                                              ),
                                                            )
                                                            .toList(),
                                                  ),
                                                ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
