import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

import '../../../res.dart';

class WaitingListBottomSheetView extends StatelessWidget {
  final String errorTitle;

  const WaitingListBottomSheetView({super.key, required this.errorTitle});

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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "شكرًا لإنضمامك لقائمة الانتظار!",
              style: AppTextStyle.s20_w700(
                color: context.colors.secondary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Gaps.vGap20,
          Image.asset(
            Res.planning,
            height: 80.h,
            width: 80.h,
          ),
          Gaps.vGap20,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              errorTitle,
              style: AppTextStyle.s14_w500(color: context.colors.textColor).copyWith(height: 2),
              textAlign: TextAlign.center,
            ),
          ),
          Gaps.vGap20,
        ],
      ),
    );

      Center(
      child: Column(
        children: [
          Container(
            width: 70,
            height: 4,
            decoration: const BoxDecoration(
                color: Color(0xffD9D9D9),
                borderRadius: BorderRadius.all(Radius.circular(10))),
          ),
          const SizedBox(
            height: 20,
          ),

        ],
      ),
    );
  }
}
