import 'package:flutter/cupertino.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/sliding_card.dart';
// import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';
// import 'package:urolog/features/konsulen/home/presentation/widgets/sliding_card.dart';

class HorizontalSlidingCardList extends StatelessWidget {
  final List<CardIcon> icons;
  final List<int> numbers;
  final List<String> texts;
  final void Function(int index)? onCardTap;

  const HorizontalSlidingCardList({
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
    if (icons.length == 1) {
      cardWidth = screenWidth - 32;
    } else if (icons.length == 2) {
      cardWidth = (screenWidth / 2) - 32;
    } else {
      cardWidth = 100; // fallback for more than 2 cards
    }

    return SizedBox(
      height: 120, // Increased height for the card layout
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: icons.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return SlidingCard(
            icon: icons[index],
            number: numbers[index],
            text: texts[index],
            width: cardWidth,
            onTap: () {
              nav.toDashboardDetailCard();
            },
          );
        },
      ),
    );
  }
}
