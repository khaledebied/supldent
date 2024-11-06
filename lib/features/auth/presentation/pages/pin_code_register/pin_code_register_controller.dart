part of 'pin_code_register_imports.dart';

class PinCodeRegisterController {
  bool? isPolitician;
  String? phone;

  Future<void> onSetRegisterPin(String pinCode, BuildContext context) async {
    print("PinCode: $isPolitician");
    if (isPolitician == true) {
      await showPoliticalSheet(context);
    } else {
     await  showSuccessPinCodeSheet(context);
    }
  }

  Future<void> onSetForgetPasswordPin(
      String pinCode, BuildContext context) async {
    print("forgetPinCode: $pinCode");
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const EnterPhone()));
  }

  Future<void> showSuccessPinCodeSheet(BuildContext context) async {
    AppBottomSheets.showSuccessBottomSheet(
      context: context,
      message: "Success Pin Code",
      isDismissible: true,
      onDismiss: () {
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> showPoliticalSheet(BuildContext context) async {
    AppBottomSheets.showPoliticalBottomSheet(
      context: context,
      isDismissible: false,
      onDismiss: () {},
    );
  }
}
