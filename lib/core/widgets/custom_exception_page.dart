import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';

import 'blurred_background.dart';

class CustomExceptionPage extends StatelessWidget {
  final String image;
  final String? headerMessage;
  final String message;
  final String buttonText;
  final Function()? onButtonPressed;

  const CustomExceptionPage(
      {super.key,
      required this.image,
      required this.headerMessage,
      required this.buttonText,
      required this.message,
      this.onButtonPressed});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (value) {
        SystemNavigator.pop();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlurredBackground(
            child: Padding(
          padding:  const EdgeInsets.symmetric(horizontal: 20,vertical: 20).r,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(),
              Column(
                children: [
                  SvgPicture.asset(image),
                  if (headerMessage != null)
                    Gaps.vGap20,
                  if (headerMessage != null)
                  Text(
                    headerMessage??"",
                    style:  AppTextStyle.s16_w700(
                      color: context.colors.textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gaps.vGap10,
                    Text(
                      message,
                      style:  AppTextStyle.s14_w500(
                        color: context.colors.textColor,
                      ).copyWith(height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                ],
              ),

              AppTextButton.maxPrimary(

                  text: buttonText, onPressed: onButtonPressed),
            ],
          ),
        )),
      ),
    );
  }
}
