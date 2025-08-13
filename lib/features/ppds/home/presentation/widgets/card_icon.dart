import 'package:flutter/cupertino.dart';

class CardIcon {
  final IconData? iconData;
  final String? assetPath; // for SVG or PNG assets
  final bool isSvg;
  const CardIcon.icon(this.iconData)
      : assetPath = null,
        isSvg = false;
  const CardIcon.asset(this.assetPath, {this.isSvg = false}) : iconData = null;
}