import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:urolog/features/ppds/research/model/research_response_index.dart';

class CardListResearch extends StatelessWidget {
  final List<Datum> items;
  final void Function(int index, Datum item)? onItemTap;
  final Color Function(int index)? cardColorBuilder;

  Color getStateStatusColor(String statusName) {
    switch (statusName.toLowerCase()) {
      case 'prosesed':
        return Colors.green;
      case 'inisiated':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData getStateStatusIcon(String statusName) {
    switch (statusName.toLowerCase()) {
      case 'initiated':
        return Icons.check_circle;
      case 'prosesed':
        return Icons.hourglass_top;
      case 'rejected':
        return Icons.cancel;
      default:
        return Icons.info_outline;
    }
  }

  const CardListResearch({
    required this.items,
    this.onItemTap,
    this.cardColorBuilder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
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
      separatorBuilder: (_, __) => SizedBox(height: 0.h),
      itemBuilder: (context, idx) {
        final item = items[idx];
        log(jsonEncode(item.history[0].toJson()));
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
              margin: EdgeInsets.all(8),
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.inisiateDate,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      item.nama,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      item.konsulen.nama,
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 180,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: getStateStatusColor(item.stateStatus.name),
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: getStateStatusColor(
                              item.stateStatus.name,
                            ).withOpacity(0.1),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                getStateStatusIcon(item.stateStatus.name),
                                color: getStateStatusColor(
                                  item.stateStatus.name,
                                ),
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text(
                                item.stateStatus.name,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: getStateStatusColor(
                                    item.stateStatus.name,
                                  ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit),
                              onPressed: () {
                                // Edit functionality
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete_outline),
                              onPressed: () {
                                // Delete functionality
                              },
                            ),
                          ],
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
