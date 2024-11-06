part of'custom_pin_code_widgets_imports.dart';
class CustomPinCodeButton extends StatelessWidget {
  final String number;
  final bool fromLogin;
  final Function(String) onEnterPinLogin;
  final Function(String) onEnterPinRegister;
  const CustomPinCodeButton({super.key, required this.number, required this.fromLogin, required this.onEnterPinLogin, required this.onEnterPinRegister});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => fromLogin
          ? onEnterPinLogin(number)
          : onEnterPinRegister(number),
      child: Container(
        height: 65.r,
        width: 65.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: context.colors.secondary, width: .5),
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
}

