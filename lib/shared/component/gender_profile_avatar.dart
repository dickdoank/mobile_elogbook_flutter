import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:urolog/app/constants/app_constants.dart';
import 'package:urolog/gen/assets.gen.dart';
import 'package:urolog/utils/di.dart';

class GenderProfileAvatar extends StatelessWidget {
  final String? gender;
  final double size;
  final String? imageUrl;
  final String defaultAvatarAsset; // Path to your default avatar asset
  final Color borderColor;
  final double borderWidth;

  const GenderProfileAvatar({
    Key? key,
    this.gender,
    this.size = 77,
    this.imageUrl,
    this.defaultAvatarAsset =
        'assets/images/default_avatar.png', // Change to your asset path
    this.borderColor = Colors.white,
    this.borderWidth = 1.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // final String? url = imageUrl ?? appData.read(kKeyProfileImageUrl);

    final String url =
        'https://lh3.googleusercontent.com/a/ACg8ocJI50U2J8pIUUJ3GXQ11k_jI4RAahaGAmSfVxZt_QiciWkBaIwpPQ=s288-c-no';

    Widget avatarChild;
    if (url != null && url.isNotEmpty) {
      avatarChild = CircleAvatar(
        radius: size / 2,
        backgroundImage: NetworkImage(url),
        backgroundColor: Colors.grey[200],
      );
    } else if (gender == "P") {
      avatarChild = CircleAvatar(
        radius: size / 2,
        backgroundColor: Colors.grey[200],
        child: SvgPicture.asset(
          Assets.icons.female,
          width: size * 0.6,
          height: size * 0.6,
          color: Colors.pinkAccent,
        ),
      );
    } else if (gender == "L") {
      avatarChild = CircleAvatar(
        radius: size / 2,
        backgroundColor: Colors.grey[200],
        child: Icon(Icons.male, size: size * 0.6, color: Colors.blueAccent),
      );
    } else {
      avatarChild = CircleAvatar(
        radius: size / 2,
        backgroundColor: Colors.grey[600],
        backgroundImage: AssetImage(defaultAvatarAsset),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: avatarChild,
    );
  }
}
