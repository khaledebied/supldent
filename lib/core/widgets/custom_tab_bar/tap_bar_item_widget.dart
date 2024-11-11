import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class TapBarItemWidget extends StatelessWidget {
  final int index;
  final int current;
  final String title;

  const TapBarItemWidget({
    super.key,
    required this.index,
    required this.current,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    var textColor =
    current == index ? context.colors.white : context.colors.subTextGreyColor;
    var containerColor =
    current == index ? context.colors.primary : Colors.transparent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10).w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: Dimens.borderRadius30PX,
      ),
      child: Text(
        title,
        style: AppTextStyle.s14_w500(color: textColor),
      ),
    );
  }
}
