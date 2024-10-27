
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/res.dart';

class UserInfoWidget extends StatelessWidget {
  const UserInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13).w,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: BorderRadius.circular(20).r,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "أحمد عبد الكريم",
                style: AppTextStyle.s14_w700(
                  color: context.colors.white,
                ),
              ),
              Gaps.vGap8,
              Text(
                "1552273637325",
                style: AppTextStyle.s14_w500(
                  color: context.colors.white,
                ),
              ),
            ],
          ),
          Image.asset(
            Res.profileCard,
            width: 27,
            height: 23,
          )
        ],
      ),
    );
  }
}
