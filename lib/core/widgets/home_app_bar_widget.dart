import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/res.dart';

class HomeAppBarWidget extends StatelessWidget {
  const HomeAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Gaps.hGap15,
          Text("صباح الخير أحمد !", style: AppTextStyle.s16_w700(color: context.colors.primary,),),
          Container(
            padding: const EdgeInsets.all(6).h,
            decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.circular(24).r,
            ),
            child: SvgPicture.asset(Res.notification),
          ),
        ],
      ),
    );
  }
}
