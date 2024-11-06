import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/enter_phone/enter_phone_imports.dart';
import 'package:flutter_tdd/res.dart';

import '../../constants/gaps.dart';
import '../../routes/router_imports.gr.dart';

class PoliticalBottomSheetView extends StatelessWidget {
  const PoliticalBottomSheetView({super.key});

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
              SvgPicture.asset(Res.successLogo, height: 45.w),
              Gaps.vGap20,
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300.w,
                    child: Text(
                      "شكرًا",
                      style: AppTextStyle.s16_w700(
                        color: context.colors.textColor,
                      ).copyWith(height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Gaps.vGap20,
                  SizedBox(
                    width: 300.w,
                    child: Text(
                      "جاري مراجعة ملفك الشخصي واعتماد تسجيلك في MONEYMOON",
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
          AppTextButton.maxPrimary(
              text: "نبهني عند اكتمال التسجيل",
              onPressed: () =>
                  AutoRouter.of(context).push( EnterPhoneRoute(),)),
          Gaps.vGap20,
        ],
      ),
    );
  }
}
