import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

import '../../constants/gaps.dart';

class TermsAndConditionsSheetView extends StatelessWidget {
  final String data;

  const TermsAndConditionsSheetView({super.key, required this.data});
  final String arabicHtmlData = """
    <p>هذا نص باللغة العربية لتجربة عرض النصوص العربية في تطبيق Flutter باستخدام مكتبة flutter_html.</p>
    <p>يمكنك تخصيص النص وتحديد اتجاه العرض إلى اليمين.</p>
  """;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      padding: EdgeInsets.all(12.r),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Terms and Conditions",
                  style: AppTextStyle.s20_w700(color: context.colors.primary),
                ),
                InkWell(
                    onTap: () => AutoRouter.of(context).pop(),
                    child: Icon(
                      Icons.close,
                      color: context.colors.primary,
                      size: 25,
                    ))
              ],
            ),
            Gaps.vGap20,
            Html(data: arabicHtmlData,style: {
              "*": Style(
                color: context.colors.textColor,
                fontSize: FontSize(14),
                fontWeight: FontWeight.w500,
              )
            },)
          ],
        ),
      ),
    );
  }
}
