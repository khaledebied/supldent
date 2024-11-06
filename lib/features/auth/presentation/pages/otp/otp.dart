part of 'otp_imports.dart';

@RoutePage(name: "OtpRoute")
class Otp extends StatefulWidget {
  final String phone;
  final bool fromLogin;

  const Otp({super.key, required this.phone, required this.fromLogin});

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  OtpController controller = OtpController();

  @override
  Widget build(BuildContext context) {
    return AuthScaffoldWidget(
        child: ListView(
      children: [
        CustomBackButtonWidget(
            onTap: () => AutoRouter.of(context).push( EnterPhoneRoute())),
        Gaps.vGap50,
        OtpHeaderWidget(phone: widget.phone),
        Gaps.vGap32,
        CustomOtpWidget(
          otpCodeInput: controller.otpCodeInput,
          phoneNumber: widget.phone,
          lockOtpCodeReason: "",
          otpCountDown: 10,
          onOtpComplete: (pin) {
            if(widget.fromLogin){
              Future.delayed(const Duration(seconds: 2), () {
                AppSnackBar.showWarningSnackBar(message: "please wait for the next update");
              });
            }else{
              Future.delayed(const Duration(seconds: 2), () {
                AutoRouter.of(context).push( RegisterRoute(
                  phone: widget.phone,
                ));
              });
            }

          },
          sendOtp: () {},
          otpError: "",
        ),
      ],
    ));
  }
}
