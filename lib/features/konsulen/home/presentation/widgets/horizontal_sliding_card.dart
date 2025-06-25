import 'package:flutter/cupertino.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/sliding_card_konsulen.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/sliding_card.dart';

class HorizontalSlidingCardListKonsulen extends StatelessWidget {
  final List<CardIconKonsulen> icons;
  final List<int> numbers;
  final List<String> texts;
  final void Function(int index)? onCardTap;

  const HorizontalSlidingCardListKonsulen({
    super.key,
    required this.icons,
    required this.numbers,
    required this.texts,
    this.onCardTap,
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
        separatorBuilder: (_, __) => const SizedBox(width: 5),
        itemBuilder: (context, index) {
          return SlidingCardKonsulen(
            icon: icons[index],
            number: numbers[index],
            text: texts[index],
            width: cardWidth,
            index: index,
            onTap: () {
              // nav.toDashboardDetailCard();
            },
          );
        },
      ),
    );
  }
}
