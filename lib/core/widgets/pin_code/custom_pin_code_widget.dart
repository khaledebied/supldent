part of 'custom_pin_code_imports.dart';

class CustomPinCodeWidget extends StatefulWidget {
  final bool fromLogin;
  final Function(String) onFinishEnterPinCode;
  final Function()? onClickBioMetric;
  final bool? clearPinCode;
  final String phone;
  final bool? isBioMetricActive;

  const CustomPinCodeWidget(
      {super.key,
      required this.fromLogin,
      required this.onFinishEnterPinCode,
      this.clearPinCode,
      this.isBioMetricActive,
      required this.phone, this.onClickBioMetric});

  @override
  State<CustomPinCodeWidget> createState() => _CustomPinCodeWidgetState();
}

class _CustomPinCodeWidgetState extends State<CustomPinCodeWidget> {
  CustomPinCodeController controller = CustomPinCodeController();
  String enteredPin = "";
  String confirmPin = "";
  bool isConfirming = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.primary,
      body: SafeArea(
        child: ListView(
          children: [
            CustomPinCodeHeader(
                confirmPin: confirmPin,
                enteredPin: enteredPin,
                isConfirming: isConfirming,
                fromLogin: widget.fromLogin),
            Gaps.vGap32,
            Directionality(
              textDirection: TextDirection.ltr,
              child: GridView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 32.r, vertical: 16.r),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 1.1,
                  crossAxisCount: 3,
                  mainAxisSpacing: 30.r,
                  crossAxisSpacing: 30.r,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  if (index == 11) {
                    return widget.isBioMetricActive==true?BiometricPinCodeButton(
                        onClickBioMetric: widget.onClickBioMetric!,):const SizedBox.shrink();
                  } else if (index == 10) {
                    return CustomPinCodeButton(
                        number: "0",
                        fromLogin: widget.fromLogin,
                        onEnterPinLogin: onEnterPinLogin,
                        onEnterPinRegister: onEnterPinRegister);
                  } else if (index == 9) {
                    // Delete button
                    return CustomPinCodeDeleteButton(
                        fromLogin: widget.fromLogin,
                        onDeletePinLogin: onDeletePinLogin,
                        onDeletePinRegister: onDeletePinRegister);
                  } else {
                    return CustomPinCodeButton(
                        number: "${index + 1}",
                        fromLogin: widget.fromLogin,
                        onEnterPinLogin: onEnterPinLogin,
                        onEnterPinRegister: onEnterPinRegister);
                  }
                },
              ),
            ),
            if (widget.fromLogin) Gaps.vGap50,
            if (widget.fromLogin)
              Align(
                alignment: Alignment.center,
                child: InkWell(
                  onTap: () => AutoRouter.of(context)
                      .push(ForgetPasswordRoute(phone: widget.phone)),
                  child: Text(
                    "نسيت الرمز السري ؟",
                    style:
                        AppTextStyle.s14_w600(color: context.colors.secondary),
                  ),
                ),
              ),
            Gaps.vGap20,
          ],
        ),
      ),
    );
  }

  void onEnterPinRegister(String number) {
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
        if (validatePin(enteredPin)) {
          isConfirming = true;
        } else {
          enteredPin = "";
         controller.showValidationPinCodeErrorSheet(context);
        }

      }

      if (confirmPin.length == 6 && isConfirming) {
        if (confirmPin == enteredPin) {
          setState(() {
            widget.onFinishEnterPinCode(enteredPin);
          });
        } else {
          setState(() {
            confirmPin = "";
            enteredPin = "";
            isConfirming = false;
            controller.showConfirmPinCodeErrorSheet(context);
          });
        }
      }
    });
  }

  void onDeletePinRegister() {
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

  void onEnterPinLogin(String number) {
    if (enteredPin.length < 6) {
      setState(() {
        enteredPin += number;
        if (enteredPin.length == 6) {
          widget.onFinishEnterPinCode(enteredPin);
        }
      });
    }
  }

  void onDeletePinLogin() {
    if (enteredPin.isNotEmpty) {
      setState(() {
        enteredPin = enteredPin.substring(0, enteredPin.length - 1);
      });
    }
  }
}
