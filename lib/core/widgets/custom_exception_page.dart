import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';

import 'blurred_background.dart';

class CustomExceptionPage extends StatelessWidget {
  final String image;
  final String message;
  final String buttonText;
  final Function()? onButtonPressed;

  const CustomExceptionPage(
      {super.key,
      required this.image,
      required this.message,
      required this.buttonText,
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
            child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(),
            SvgPicture.asset(image),
            Gaps.vGap20,
            Text(
              message,
              style: const AppTextStyle.s16_w500(
                color: Color(0xff777E90),
              ),
              textAlign: TextAlign.center,
            ),
            AppTextButton.maxPrimary(
                text: buttonText, onPressed: onButtonPressed),
          ],
        )),
      ),
    );
  }
}
