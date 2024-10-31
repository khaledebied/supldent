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
}
