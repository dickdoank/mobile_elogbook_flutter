import 'dart:math';
import 'package:flutter/material.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/sliding_card.dart';

class HorizontalSlidingCardList extends StatelessWidget {
  final List<CardIcon> icons;
  final List<int> numbers;
  final List<String> texts;
  final List<int?> setupIds;
  final void Function(int index, int setupId)? onItemTap;
  final EdgeInsetsGeometry? padding;

  const HorizontalSlidingCardList({
    super.key,
    required this.icons,
    required this.numbers,
    required this.texts,
    required this.setupIds,
    this.onItemTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    // Pastikan itemCount aman untuk icons/numbers/texts
    final itemCount = [icons.length, numbers.length, texts.length].reduce(min);
    if (itemCount == 0) return const SizedBox.shrink();

    final screenWidth = MediaQuery.of(context).size.width;
    double cardWidth;
    if (itemCount == 1) {
      cardWidth = screenWidth - 32;
    } else if (itemCount == 2) {
      cardWidth = (screenWidth / 2) - 32;
    } else if (itemCount == 4) {
      cardWidth = (screenWidth / 4) - 18;
    } else {
      cardWidth = min(140, (screenWidth / 3) - 20);
    }

    final double listHeight = max(85, cardWidth);

    return SizedBox(
      height: listHeight,
      child: ListView.separated(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return SlidingCard(
            icon: icons[index],
            number: numbers[index],
            text: texts[index],
            width: cardWidth,
            index: index,
            onTap: () {
              // Ambil setupId aman dari VM list
              final int? rawId =
                  (index < setupIds.length) ? setupIds[index] : null;

              if (rawId == null || rawId == 0) {
                // ScaffoldMessenger.of(context).showSnackBar(
                //   const SnackBar(content: Text('SetupId belum tersedia')),
                // );
                return;
              }

              // Debug optional
              debugPrint('Tap card $index -> setupId=$rawId');

              // Lempar ke callback parent (contoh: navigate)
              onItemTap?.call(index, rawId);
            },
          );
        },
      ),
    );
  }
}
