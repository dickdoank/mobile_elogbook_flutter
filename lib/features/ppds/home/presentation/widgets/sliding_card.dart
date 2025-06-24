import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:urolog/features/ppds/home/presentation/widgets/card_icon.dart';
import 'package:urolog/gen/colors.gen.dart';
import 'package:urolog/shared/component/text_custom.dart';

class SlidingCard extends StatelessWidget {
  final CardIcon icon;
  final int number;
  final String text;
  final VoidCallback? onTap;
  final double? width;
  final Color cardColor;
  final IconData? backgroundIcon;
  final Gradient? backgroundIconGradient;
  final int index;

  const SlidingCard({
    super.key,
    required this.icon,
    required this.number,
    required this.text,
    this.onTap,
    this.width,
    this.cardColor = const Color(0xFFEFEFEF),
    this.backgroundIcon,
    this.backgroundIconGradient,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    Widget iconWidget;
    if (icon.iconData != null) {
      iconWidget = Icon(icon.iconData, color: Colors.black, size: 55);
    } else if (icon.assetPath != null && icon.isSvg) {
      iconWidget = SvgPicture.asset(icon.assetPath!, height: 55);
    } else if (icon.assetPath != null) {
      iconWidget = Image.asset(icon.assetPath!, height: 55);
    } else {
      iconWidget = SizedBox.shrink();
    }

    final Gradient defaultBgGradient = LinearGradient(
      colors: [
        index == 0
            ? AppColors.mainBlueColor
            : index == 1
            ? AppColors.mainYellowColor
            : index == 2
            ? AppColors.mainGreenColor
            : AppColors.mainPurpleColor,
        index == 0
            ? AppColors.mainBlueSecondColor.withOpacity(0.7)
            : index == 1
            ? AppColors.mainYellowSecondColor.withOpacity(0.7)
            : index == 2
            ? AppColors.mainGreenSecondColor.withOpacity(0.7)
            : AppColors.mainPurpleSecondColor.withOpacity(0.7),
      ],
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    );

    final Gradient usedBgGradient = backgroundIconGradient ?? defaultBgGradient;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        color:
            index == 0
                ? AppColors.mainBlueColor
                : index == 1
                ? AppColors.mainYellowColor
                : index == 2
                ? AppColors.mainGreenColor
                : AppColors.mainPurpleColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        child: SizedBox(
          width: width ?? 100,
          height: 50,
          child: Stack(
            children: [
              // Background icon with gradient
              Positioned(
                left: 5,
                top: 5,
                child: ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return usedBgGradient.createShader(bounds);
                  },
                  blendMode: BlendMode.srcIn,
                  child: iconWidget,
                ),
              ),
              // Foreground content
              Stack(
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 8.0,
                      ),
                      child: Column(
                        // this part need center of card, current is center of card
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextCustom(
                            text: '$number',
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          TextCustom(
                            text:
                                text.trim().split(' ').length == 2
                                    ? text.trim().replaceFirst(' ', '\n')
                                    : text,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
