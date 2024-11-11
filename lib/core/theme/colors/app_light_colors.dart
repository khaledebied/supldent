import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class AppLightColors extends AppColors {
  @override
  Color get primary => const Color(0xFF064C7D);

  @override
  Color get primaryLight => const Color(0xFF9DB2CE);

  @override
  Color get secondary => const Color(0xff3FC1CB);

  @override
  Color get white => const Color(0xffFCFCFD);

  @override
  Color get background => const Color(0xffF5FCFF);

  @override
  Color get appBarColor => const Color(0xFFF9656B);

  @override
  Color get black => Colors.black;

  @override
  Color get blackOpacity => Colors.black45;

  @override
  Color get greyWhite => Colors.grey.withOpacity(.2);

  @override
  Color get disableGray => const Color(0xFFCBCBCB);

  @override
  Color get green => Colors.green;

  @override
  Color get textColor => const Color(0xff3C4245);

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
  Color get tealColor => const Color(0xFF319795);
}
