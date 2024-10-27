part of'otp_widgets_imports.dart';

class OtpPinFields extends StatelessWidget {
  final OtpController controller;
  const OtpPinFields({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return  Pinput(
      controller: controller.otpCodeInput,
      androidSmsAutofillMethod:
      AndroidSmsAutofillMethod.smsUserConsentApi,
      listenForMultipleSmsOnAndroid: true,
      autofillHints: const [
        AutofillHints.oneTimeCode,
      ],
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly, // Allows only digits (0-9)
        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')), // Restrict input to English digits
      ],
      defaultPinTheme: PinTheme(
        width: 53,
        height: 60,
        textStyle: AppTextStyle.s20_w600(color: context.colors.textColor),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
      ),
      enabled: true,
      onChanged: (pin) {

      },
      onCompleted: (pin) {},
    );
  }
}
