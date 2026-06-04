import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Dimens {
  static double cardBorderRadius = 10.w;

  /// Canonical border radius for all app buttons (30 px).
  static const double buttonBorderRadius = 30.0;

  static const double font_sp10 = 10.0;
  static const double font_sp12 = 12.0;
  static const double font_sp14 = 14.0;
  static const double font_sp15 = 15.0;
  static const double font_sp16 = 16.0;
  static const double font_sp18 = 18.0;
  static const double font_sp20 = 20.0;
  static const double font_sp22 = 22.0;
  static const double font_sp24 = 24.0;
  static const double font_sp26 = 26.0;
  static const double font_sp28 = 28.0;
  static const double font_sp30 = 30.0;
  static const double font_sp32 = 32.0;
  static const double font_sp38 = 38.0;

  static const double dp1 = 1;
  static const double dp2 = 2;
  static const double dp3 = 3;
  static const double dp4 = 4;
  static const double dp6 = 6;
  static const double dp5 = 5;
  static const double dp7 = 7;
  static const double dp8 = 8;
  static const double dp10 = 10;
  static const double dp12 = 12;
  static const double dp13 = 13;
  static const double dp14 = 14;
  static const double dp15 = 15;
  static const double dp16 = 16;
  static const double dp20 = 20;
  static const double dp22 = 22;
  static const double dp24 = 24;
  static const double dp28 = 28;
  static const double dp30 = 30;
  static const double dp32 = 32;
  static const double dp40 = 40;
  static const double dp50 = 50;
  static const double dp64 = 64;
  static const double dp80 = 80;
  static const double dp96 = 96;
  static const double dp128 = 128;
  static const double dp256 = 256;

  static const EdgeInsetsGeometry defaultPaddingOfOptionButton =
  EdgeInsetsDirectional.only(top: 10, bottom: 10, start: 12, end: 12);
  static const double appBarHeight = 62;
  static const double searchBarHeight = 56;

  static EdgeInsets marginH15V10 = const EdgeInsets.symmetric(horizontal: 15, vertical: 10).r;
  static EdgeInsets marginH15 = const EdgeInsets.symmetric(horizontal: 15).r;
  static EdgeInsets marginH15V8 = const EdgeInsets.symmetric(horizontal: 15, vertical: 8).r;
  static EdgeInsets margiH10V15 = const EdgeInsets.symmetric(horizontal: 10, vertical: 15).r;
  static EdgeInsets margiH10V10 = const EdgeInsets.symmetric(horizontal: 10, vertical: 10).r;
  static EdgeInsets margiH10V5 = const EdgeInsets.symmetric(horizontal: 10, vertical: 5).r;
  static EdgeInsets paddingH8V11 = const EdgeInsets.symmetric(horizontal: 8, vertical: 11).r;
  static EdgeInsets paddingH5V12 = const EdgeInsets.symmetric(horizontal: 5, vertical: 12).r;

  static EdgeInsets paddingH5V8 = const EdgeInsets.symmetric(horizontal: 5, vertical: 8).r;
  static EdgeInsets paddingH20V15 = const EdgeInsets.symmetric(horizontal: 20, vertical: 15).r;
  static EdgeInsets paddingH20V10 = const EdgeInsets.symmetric(horizontal: 20, vertical: 10).r;
  static EdgeInsets paddingH15V20 = const EdgeInsets.symmetric(horizontal: 15, vertical: 20).r;
  static EdgeInsets paddingH6V11 = const EdgeInsets.symmetric(horizontal: 6, vertical: 11).r;
  static EdgeInsets paddingOnlyTop5 = const EdgeInsets.only(top: 8).r;
  static EdgeInsets paddingOnlyBottom15 = const EdgeInsets.only(bottom: 15).r;
  static EdgeInsets paddingT10B20 = const EdgeInsets.only(top: 10,bottom: 20).r;
  static EdgeInsets paddingT20B10 = const EdgeInsets.only(top: 20,bottom: 10).r;
  static EdgeInsets paddingAll30 = const EdgeInsets.all(30).r;


  static EdgeInsets marginBottom30 = const EdgeInsets.only(bottom: 30).r;
  static EdgeInsets marginV5 = const EdgeInsets.symmetric( vertical: 5).r;
  static EdgeInsets marginH20 = const EdgeInsets.symmetric( horizontal: 20).r;
  static EdgeInsets marginV10 = const EdgeInsets.symmetric( vertical: 10).r;
  static EdgeInsets marginV20 = const EdgeInsets.symmetric( vertical: 20).r;
  static EdgeInsets paddingV15 = const EdgeInsets.symmetric(vertical: 15).r;
  static EdgeInsets paddingV20 = const EdgeInsets.symmetric(vertical: 20).r;

  static EdgeInsets paddingV11 = const EdgeInsets.symmetric(vertical: 11).r;
  static EdgeInsets paddingV25 = const EdgeInsets.symmetric(vertical: 25).r;
  static EdgeInsets paddingV30 = const EdgeInsets.symmetric(vertical: 30).r;
  static EdgeInsets paddingV10 = const EdgeInsets.symmetric(vertical: 10).r;
  static EdgeInsets paddingH10 = const EdgeInsets.symmetric(horizontal: 10).r;
  static EdgeInsets paddingH15 = const EdgeInsets.symmetric(horizontal: 15).r;
  static EdgeInsets paddingH5 = const EdgeInsets.symmetric(horizontal: 5).r;

  static const BorderRadius sheetBorderRadius = BorderRadius.vertical(top: Radius.circular(20));
  static const BorderRadius borderRadius5PX = BorderRadius.all(Radius.circular(10));
  static const BorderRadius borderRadius10PX = BorderRadius.all(Radius.circular(10));
  static const BorderRadius borderRadius15PX = BorderRadius.all(Radius.circular(15));
  static const BorderRadius borderRadius25PX = BorderRadius.all(Radius.circular(25));

  static EdgeInsets listViewPadding = const EdgeInsets.symmetric(horizontal: 16, vertical: 10).w;

  static const BorderRadius borderRadius30PX = BorderRadius.all(Radius.circular(30));
  static const BorderRadius borderRadius50PX = BorderRadius.all(Radius.circular(50));
  static const BorderRadius bottomSheetRadius = BorderRadius.only(topRight: Radius.circular(25), topLeft: Radius.circular(25));
  static  BorderRadius cirBorderRadius(double radius) =>  BorderRadius.all(Radius.circular(radius)).r;
}
