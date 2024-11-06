part of 'pin_code_login_imports.dart';

@RoutePage(name: "PinCodeLoginRoute")
class PinCodeLogin extends StatefulWidget {
  final String phone;

  const PinCodeLogin({super.key, required this.phone});

  @override
  State<PinCodeLogin> createState() => _PinCodeLoginState();
}

class _PinCodeLoginState extends State<PinCodeLogin> {
  @override
  Widget build(BuildContext context) {
    return CustomPinCodeWidget(
      phone: widget.phone,
      fromLogin: true,
      onFinishEnterPinCode: (String pinCode) {
        AutoRouter.of(context)
            .push(OtpRoute(phone: widget.phone, fromLogin: true));
      },
    );
  }
}
