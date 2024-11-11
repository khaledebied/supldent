import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class AppDarkColors extends AppColors {

  @override
  Color get primary => const Color(0xFF064C7D);

  @override
  Color get primaryLight => const Color(0xFF9DB2CE);

  @override
  Color get secondary => const Color(0xff30e3a0);

  @override
  Color get white => Colors.black;

  @override
  Color get appBarColor => const Color(0xFFF9656B);

  @override
  Color get black => Colors.white;

  @override
  Color get background => const Color(0xFFF5FCFF);

  @override
  Color get blackOpacity => Colors.white70;

  @override
  Color get greyWhite => Colors.grey.withOpacity(.2);

  @override
  Color get disableGray=> Colors.black38;

  @override
  Color get green=>  Colors.green;

  @override
  Color get textColor => const Color(0xFF181D27);

  @override
  Color get profileTextColor => const Color(0xff181D27);

  @override
  Color get textGreyColor => const Color(0xFFAFB5C5);

  @override
  Color get subTextGreyColor => const Color(0xFF777E90);

  @override
  Color get dangerColor => const Color(0xFFE04141);

  @override
  Color get disableButton => const Color(0xFFC5D9E7);

  @override
  Color get answerColor => const Color(0xFF777E90);

  @override
  // TODO: implement tealColor
  Color get tealColor => const Color(0xFF319795);

}