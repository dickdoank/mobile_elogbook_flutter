import 'package:flutter/cupertino.dart';

class CardIconKonsulen {
  final IconData? iconData;
  final String? assetPath; // for SVG or PNG assets
  final bool isSvg;
  const CardIconKonsulen.icon(this.iconData) : assetPath = null, isSvg = false;
  const CardIconKonsulen.asset(this.assetPath, {this.isSvg = false})
    : iconData = null;
}
