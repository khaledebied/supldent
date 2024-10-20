
import 'package:blur/blur.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../res.dart';

class BlurredBackground extends StatelessWidget {
  final Widget child;
  const BlurredBackground({required this.child,super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: 1,
          child: Blur(
            blur: 1,
            child: Image.asset(Res.backgroundHeader),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          child: Blur(
            blur: 50,
            child: SvgPicture.asset(Res.backgroundFooter),
          ),
        ),
        child,

      ],
    );
  }
}
