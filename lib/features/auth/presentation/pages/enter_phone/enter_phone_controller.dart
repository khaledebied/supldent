part of 'enter_phone_imports.dart';

class EnterPhoneController {
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();

  Future<void> onEnterPhone(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      btnKey.currentState!.animateForward();
      Future.delayed(const Duration(seconds: 2), () {
        btnKey.currentState!.animateReverse();
        phoneController.text != "555555555"
            ? AutoRouter.of(context).push(OtpRoute(
            phone: phoneController.text,
            fromLogin: false))
            : AutoRouter.of(context)
            .push(PinCodeLoginRoute(phone: '555555555'));
      });
    }
  }

  void fromWaitingListSheet(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      AppBottomSheets.showWaitingListBottomSheet(
        isDismissible: true,
          onDismiss: ()=>AutoRouter.of(context).pop(),
          context: context, errorTitle: "لكثرة طلبات التسجيل ولتقديم أفضل تجربة للجميع، انتظر مننا رسالة SMS أول مانكون جاهزين لاستقبالك");
    });
  }

  void showNewDeviceLoginSheet(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      AppBottomSheets.showNewDeviceLoginBottomSheet(
          context: context,
          isDismissible: true,
          onDismiss: () {
            Navigator.of(context).pop();
          },
          onTap: ()=>AutoRouter.of(context).push(PinCodeLoginRoute(phone: phoneController.text)),
          errorTitle: " محاولة تسجيل دخول من جهاز جديد لأول مرة.. يرجى التأكيد لاستكمال عملية تسجيل الدخول");
    });
  }
}