part of 'custom_pin_code_widgets_imports.dart';

class CustomPinCodeDeleteButton extends StatelessWidget {
  final bool fromLogin;
  final Function() onDeletePinLogin;
  final Function() onDeletePinRegister;

  const CustomPinCodeDeleteButton(
      {super.key,
      required this.fromLogin,
      required this.onDeletePinLogin,
      required this.onDeletePinRegister});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => fromLogin ? onDeletePinLogin() : onDeletePinRegister(),
      child: Container(
        alignment: Alignment.center,

        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: context.colors.white, width: .5),
        ),
        child: Container(
          padding: EdgeInsets.all(2.r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: context.colors.white, width: 2),
          ),
          child: Icon(
            Icons.clear,
            size: 13.r,
            color: context.colors.white,
          ),
        ),
      ),
    );
  }
}
