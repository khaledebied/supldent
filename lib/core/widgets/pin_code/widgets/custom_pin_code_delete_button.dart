part of'custom_pin_code_widgets_imports.dart';
class CustomPinCodeDeleteButton extends StatelessWidget {
  final bool fromLogin;
  final Function ()onDeletePinLogin;
  final Function() onDeletePinRegister;
  const CustomPinCodeDeleteButton({super.key, required this.fromLogin, required this.onDeletePinLogin, required this.onDeletePinRegister});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:()=>fromLogin ? onDeletePinLogin() : onDeletePinRegister(),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color:context.colors.secondary, width: .5),
        ),
        child: const Center(
          child: Icon(Icons.backspace, color: Colors.white),
        ),
      ),
    );
  }
}
