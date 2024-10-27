import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

import '../theme/text/app_text_style.dart';

class CustomFieldHeaderText extends StatelessWidget {
  final String title;
  const CustomFieldHeaderText({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.only(bottom: 20.r),
      child: Text(title,
          style: AppTextStyle.s12_w700(
              color: context.colors.textColor)),
    );
  }
}
