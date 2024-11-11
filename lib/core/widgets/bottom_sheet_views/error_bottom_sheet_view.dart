import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/res.dart';

import '../../constants/gaps.dart';

class ErrorBottomSheetView extends StatelessWidget {
  final String errorTitle;
  final String? title;
  final Widget? actionButtons;

  const ErrorBottomSheetView({super.key, required this.errorTitle, this.actionButtons,this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      margin: EdgeInsets.symmetric(
        horizontal: 0.w,
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 4,
            margin: EdgeInsets.only(top: 10.h),
            decoration: const BoxDecoration(
                color: Color(0xffD9D9D9),
                borderRadius: BorderRadius.all(Radius.circular(10))),
          ),
          Gaps.vGap20,
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                Res.errorLogo,
                height: 55.w,
                width: 55.w,
              ),
              Gaps.vGap20,
              if(title!=null)SizedBox(
                width: 300.w,
                child: Text(
                  title??"",
                  style: AppTextStyle.s16_w700(
                    color: context.colors.textColor,
                  ).copyWith(height: 1.5),
                  textAlign: TextAlign.center,
                ),
              ),
             if(title !=null) Gaps.vGap20,
              SizedBox(
                width: 300.w,
                child: Text(
                  errorTitle,
                  style: AppTextStyle.s14_w600(
                    color: context.colors.textColor,
                  ).copyWith(height: 2),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          Gaps.vGap32,
          actionButtons ?? Gaps.empty,
        ],
      ),
    );
  }
}
