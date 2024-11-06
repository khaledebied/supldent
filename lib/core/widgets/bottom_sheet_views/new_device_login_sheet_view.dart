import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

import '../../../res.dart';
import '../../constants/gaps.dart';
import '../../theme/text/app_text_style.dart';
import '../app_button.dart';

class NewDeviceLoginSheetView extends StatelessWidget {
  final Function()onTap;
  final String errorTitle;
  const NewDeviceLoginSheetView({super.key, required this.onTap, required this.errorTitle});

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
              SvgPicture.asset(Res.errorLogo, height: 45.w),
              Gaps.vGap20,
              SizedBox(
                width: 300.w,
                child: Text(
                  " محاولة تسجيل دخول من جهاز جديد لأول مرة.. يرجى التأكيد لاستكمال عملية تسجيل الدخول",
                  style: AppTextStyle.s16_w700(
                    color: context.colors.textColor,
                  ).copyWith(height: 1.5),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          Gaps.vGap20,
          AppTextButton.maxPrimary(
              text: "تأكيد",
              onPressed: onTap,),
          Gaps.vGap20,
        ],
      ),
    );
  }
}
