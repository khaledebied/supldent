part of'pin_code_imports.dart';

@RoutePage(name: "PinCodeRoute")
class PinCode extends StatefulWidget {
  final bool fromLogin;
  final String phone;
  final bool isPolitician;
  const PinCode({super.key, required this.fromLogin, required this.phone, required this.isPolitician});

  @override
  State<PinCode> createState() => _PinCodeState();
}

class _PinCodeState extends State<PinCode> {
  @override
  Widget build(BuildContext context) {
    return const CustomPinCodeWidget();
  }
}
