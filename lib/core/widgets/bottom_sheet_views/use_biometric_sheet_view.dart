import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

import '../../../res.dart';
import '../../constants/gaps.dart';
import '../../theme/text/app_text_style.dart';

class UseBiometricSheetView extends StatelessWidget {
  final Function() onUserSelectBiometricPressed;
  final Function() onUserSelectDisablePressed;
  const UseBiometricSheetView({super.key, required this.onUserSelectBiometricPressed, required this.onUserSelectDisablePressed});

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
              SvgPicture.asset(Res.faceid, height: 65.w,width: 65.w,color: context.colors.primary,),
              Gaps.vGap20,
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300.w,
                    child: Text(
                      "استخدم السمات الحيوية",
                      style: AppTextStyle.s16_w700(
                        color: context.colors.primary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Gaps.vGap20,
                  SizedBox(
                    width: 300.w,
                    child: Text(
                      "لتسجيل الدخول بشكل أسهل",
                      style: AppTextStyle.s12_w500(
                        color: context.colors.textColor,
                      ).copyWith(height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Gaps.vGap20,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: onUserSelectBiometricPressed,
                child: Text(
                  "نعم",
                  style: AppTextStyle.s16_w500(
                    color: context.colors.primary,
                  ),
                ),
              ),
              Container(
                width: .5,
                height: 40.h,
                color: context.colors.textGreyColor,
              ),
              InkWell(
                onTap: onUserSelectDisablePressed,
                child: Text(
                  "لاحقًا",
                  style: AppTextStyle.s16_w500(
                    color: context.colors.textGreyColor,
                  ),
                ),
              ),
            ],
          ),
          Gaps.vGap20,
        ],
      ),
    );
  }
}
