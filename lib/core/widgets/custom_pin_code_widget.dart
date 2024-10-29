import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/custom_back_button_widget.dart';
import 'package:flutter_tdd/res.dart';

class CustomPinCodeWidget extends StatefulWidget {
  const CustomPinCodeWidget({super.key});

  @override
  State<CustomPinCodeWidget> createState() => _CustomPinCodeWidgetState();
}

class _CustomPinCodeWidgetState extends State<CustomPinCodeWidget> {
  String enteredPin = "";
  String confirmPin = "";
  bool isConfirming = false;
  bool isError = false;

  void onNumberPressed(String number) {
    setState(() {
      if (isConfirming) {
        if (confirmPin.length < 6) {
          confirmPin += number;
        }
      } else {
        if (enteredPin.length < 6) {
          enteredPin += number;
        }
      }

      if (enteredPin.length == 6 && !isConfirming) {
        isConfirming = true;
      }

      if (confirmPin.length == 6 && isConfirming) {
        if (confirmPin == enteredPin) {
          setState(() {
            isError = false;
          });
        } else {
          setState(() {
            isError = true;
            confirmPin = "";
            enteredPin = "";
            isConfirming = false;
          });
        }
      }
    });
  }

  // Method to handle delete button press
  void onDeletePressed() {
    setState(() {
      if (isConfirming) {
        if (confirmPin.isNotEmpty) {
          confirmPin = confirmPin.substring(0, confirmPin.length - 1);
        }
      } else {
        if (enteredPin.isNotEmpty) {
          enteredPin = enteredPin.substring(0, enteredPin.length - 1);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.primary,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(
              alignment: AlignmentDirectional.topStart,
              child: CustomBackButtonWidget(
                  color: Colors.white,
                  onTap: () {
                    Navigator.of(context).pop();
                  }),
            ),
            Gaps.vGap20,
            SvgPicture.asset(Res.whiteLogo, height: 46.h),
            Gaps.vGap32,
            Text(
              isConfirming ? 'تأكيد الرمز السري' : 'إنشاء الرمز السري',
              style: const AppTextStyle.s20_w700(color: Colors.white),
            ),

            Gaps.vGap32,

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8).r,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index <
                              (isConfirming
                                  ? confirmPin.length
                                  : enteredPin.length)
                          ? context.colors.secondary
                          : Colors.grey[400],
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: 8),

            // Error Message
            if (isError)
              const Text(
                'الرمزان غير متطابقين. حاول مرة أخرى.',
                style: TextStyle(color: Colors.redAccent, fontSize: 16),
              ),
            Gaps.vGap32,

            Expanded(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: GridView.builder(
                  padding:
                      EdgeInsets.symmetric(horizontal: 32.r, vertical: 16.r),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 1.1,
                    crossAxisCount: 3,
                    mainAxisSpacing: 16.r,
                    crossAxisSpacing: 16.r,
                  ),
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    if (index == 11) {
                      // Empty placeholder
                      return const SizedBox.shrink();
                    } else if (index == 10) {
                      // Number 0 button
                      return _buildNumberButton("0");
                    } else if (index == 9) {
                      // Delete button
                      return _buildDeleteButton();
                    } else {
                      // Number buttons 1-9
                      return _buildNumberButton("${index + 1}");
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for number buttons
  Widget _buildNumberButton(String number) {
    return GestureDetector(
      onTap: () => onNumberPressed(number),
      child: Container(
        height: 70.r,
        width: 70.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: .5),
        ),
        child: Center(
          child: Text(
            number,
            style: const AppTextStyle.s26_w700(color: Colors.white),
          ),
        ),
      ),
    );
  }

  // Widget for delete button
  Widget _buildDeleteButton() {
    return GestureDetector(
      onTap: onDeletePressed,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: .5),
        ),
        child: const Center(
          child: Icon(Icons.backspace, color: Colors.white),
        ),
      ),
    );
  }
}
