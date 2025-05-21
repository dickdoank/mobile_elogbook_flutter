import 'package:flutter/cupertino.dart';
import 'package:urolog/app/router/config/route_extention.dart';
import 'package:urolog/features/home/presentation/widgets/card_icon.dart';
import 'package:urolog/features/home/presentation/widgets/sliding_card.dart';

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
            onTap: () {
              nav.toDashboardDetailCard();
            },
          );
        },
      ),
    );
  }
}
