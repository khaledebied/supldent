part of 'nafath_imports.dart';

class NafathController {
  void showSuccessNafathSheet(
      BuildContext context, bool isPolitician, String phone) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 2));
      AppBottomSheets.showSuccessBottomSheet(
              isDismissible: false,
              context: context,
              message: "تم تسجيلك بنجاح")
          .then((value) {
            Future.delayed(const Duration(seconds: 2), () {});
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => PinCodeRegister(
                phone: phone, isPolitician: isPolitician, fromRegister: true)));
      });
    });
  }
}
