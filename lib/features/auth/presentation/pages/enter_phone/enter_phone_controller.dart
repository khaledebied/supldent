part of 'enter_phone_imports.dart';

class EnterPhoneController {
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();
  final FocusNode phoneFocusNode = FocusNode();
  final FocusNode submitFocusNode = FocusNode();
  final FocusNode nextFocusNode = FocusNode();

  Future<void> onEnterPhone(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      btnKey.currentState!.animateForward();
      Future.delayed(const Duration(seconds: 2), () {
        btnKey.currentState!.animateReverse();
        AutoRouter.of(context)
            .push(OtpRoute(phone: phoneController.text, fromLogin: false));
      });
    }
  }
}
