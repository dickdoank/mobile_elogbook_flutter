import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/sliding_card_konsulen.dart';

class HorizontalSlidingCardListKonsulen extends StatelessWidget {
  final List<CardIconKonsulen> icons;
  final List<int> numbers;
  final List<String> texts;
  final List<int?> setupIds;
  final void Function(int index, int setupId)? onItemTap;
  final EdgeInsetsGeometry? padding;

  const HorizontalSlidingCardListKonsulen({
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
    final screenWidth = MediaQuery.of(context).size.width;
    double cardWidth;
    // cardWidth = (screenWidth / icons.length) - 18;
    if (icons.length == 1) {
      cardWidth = screenWidth - 32;
    } else if (icons.length == 2) {
      cardWidth = (screenWidth / 2) - 32;
    } else if (icons.length == 4) {
      cardWidth = (screenWidth / 4) - 18;
    } else {
      cardWidth = 100; // fallback for more than 2 cards
    }

    return SizedBox(
      height:
          cardWidth < 85
              ? 85
              : cardWidth, // Increased height for the card layout
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: icons.length,
        separatorBuilder: (_, _) => const SizedBox(width: 5),
        itemBuilder: (context, index) {
          return SlidingCardKonsulen(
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
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('SetupId belum tersedia')),
                );
                return;
              }

              // Debug optional
              debugPrint('Tap card $index -> setupId=$rawId');

              // Lempar ke callback parent (contoh: navigate)
              onItemTap?.call(index, rawId);
              // nav.toDashboardDetailCard();
            },
          );
        },
      ),
    );
  }
}
