part of 'forget_otp_imports.dart';

class ForgetOtp extends StatefulWidget {
  final ForgetPasswordController pageController;

  const ForgetOtp({super.key, required this.pageController});

  @override
  State<ForgetOtp> createState() => _ForgetOtpState();
}

class _ForgetOtpState extends State<ForgetOtp> {
  ForgetOtpController controller = ForgetOtpController();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        OtpHeaderWidget(phone: widget.pageController.phone ?? ""),
        Gaps.vGap32,
        CustomOtpWidget(
          otpCodeInput: controller.otpCodeInput,
          phoneNumber: widget.pageController.phone ?? "",
          lockOtpCodeReason: "",
          otpCountDown: 10,
          onOtpComplete: (pin) {
            Future.delayed(const Duration(seconds: 1), () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => PinCodeRegister(
                      phone: widget.pageController.phone ?? "",
                      isPolitician: false,
                      fromRegister: false)));
            });
          },
          sendOtp: () {},
          otpError: "",
        ),
      ],
    );
  }
}
