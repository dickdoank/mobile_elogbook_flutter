import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:urolog/features/konsulen/home/presentation/widgets/card_icon.dart';

class SlidingCard extends StatelessWidget {
  final CardIcon icon;
  final int number;
  final String text;
  final VoidCallback? onTap;
  final double? width;

  const SlidingCard({
    super.key,
    required this.icon,
    required this.number,
    required this.text,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    Widget iconWidget;
    if (icon.iconData != null) {
      iconWidget = Icon(icon.iconData, color: Colors.black, size: 14);
    } else if (icon.assetPath != null && icon.isSvg) {
      iconWidget = SvgPicture.asset(icon.assetPath!, width: 14, height: 14);
    } else if (icon.assetPath != null) {
      iconWidget = Image.asset(icon.assetPath!, width: 14, height: 14);
    } else {
      iconWidget = SizedBox.shrink();
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        color: const Color(0xFFEFEFEF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        child: SizedBox(
          width: width ?? 100,
          height: 100,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                iconWidget,
                Text(
                  '$number',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10, color: Colors.black),
                  softWrap: true,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
