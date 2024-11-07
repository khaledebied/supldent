part of 'pin_code_register_imports.dart';

@RoutePage(name: "PinCodeRegisterRoute")
class PinCodeRegister extends StatefulWidget {
  final String phone;
  final bool isPolitician;
  final bool fromRegister;

  const PinCodeRegister(
      {super.key,
      required this.phone,
      required this.isPolitician, required this.fromRegister});

  @override
  State<PinCodeRegister> createState() => _PinCodeRegisterState();
}

class _PinCodeRegisterState extends State<PinCodeRegister> {
  PinCodeRegisterController controller = PinCodeRegisterController();

  @override
  void initState() {
    controller.isPolitician = widget.isPolitician;
    controller.phone = widget.phone;
    controller.checkIfUserHasEnableBiometricOnHisDevice(context);
    controller.getAvailableBiometricType(context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return CustomPinCodeWidget(
      phone: widget.phone,
      fromLogin: false,
      onFinishEnterPinCode: (String pinCode) {
        if(widget.fromRegister){
          return controller.onSetRegisterPin(pinCode,context);
        }else{
          return controller.onSetForgetPasswordPin(pinCode,context);

        }
      },
    );
  }
}
