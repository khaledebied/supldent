part of 'custom_pin_code_imports.dart';

class CustomPinCodeController {
  Future<void> showConfirmPinCodeErrorSheet(BuildContext context) async {
    AppBottomSheets.showErrorBottomSheet(
      context: context,
      errorTitle: "Pin code does not match",
      isDismissible: true,
      onDismiss: () {
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> showValidationPinCodeErrorSheet(BuildContext context) async {
    AppBottomSheets.showErrorBottomSheet(
        isDismissible: true,
        onDismiss: () => AutoRouter.of(context).pop(),
        context: context,
        title: 'الرمز السري ضعيف\nلحمايتك .. جرب رمز سري أكثر صعوبة',
        errorTitle: '• يتكون من 6 أرقام.\n'
            '• لا يتبع نمطًا متسلسلاً من الأرقام.\n'
            '• لا يحتوي على أرقام متكررة أكثر من ٣ مرات.');
  }
}
