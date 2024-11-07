part of 'pin_code_register_imports.dart';

class PinCodeRegisterController {
  bool? isPolitician;
  String? phone;
  GenericBloc<bool> isBiometricAllowedCubit = GenericBloc<bool>(false);
  GenericBloc<String> biometricTypeCubit = GenericBloc<String>("FINGERPRINT");

  Future<void> onSetForgetPasswordPin(
      String pinCode, BuildContext context) async {
    print("forgetPinCode: $pinCode");
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const EnterPhone()));
  }

  // ------------------  register implementation ------------------
  Future<void> onSetRegisterPin(String pinCode, BuildContext context) async {
    print("PinCode: $isPolitician");
    if (isBiometricAllowedCubit.state.data == true) {
      await showEnableBioMetricSheet(context);
    } else if (isPolitician == true) {
      await showPoliticalSheet(context);
    } else {
      await showSuccessSheet(context);
    }
  }

  ///1. Show the biometric sheet
  Future<void> showEnableBioMetricSheet(BuildContext context) async {
    AppBottomSheets.showUseBiometricSheet(
        context: context,
        onUserSelectBiometricPressed: () =>
            onUserSelectBiometricPressed(context),
        onUserSelectDisablePressed: () => onUserSelectDisablePressed(context));
  }

  Future<void> onUserSelectBiometricPressed(BuildContext context) async {
    await AutoRouter.of(context)
        .pop()
        .then((value) => onUserClickYesToUseBiometric(context));
  }

  Future<void> onUserSelectDisablePressed(BuildContext context) async {
    AutoRouter.of(context).pop().then((value) {
      if (isPolitician == true) {
        showPoliticalSheet(context);
      } else {
        showSuccessSheet(context).then((value) {
          Future.delayed(const Duration(seconds: 2), () {
            AutoRouter.of(context).push(HomeRoute(index: 0));
          });

          /// then continue to home and integrate Apis
        });
      }
    });
  }

  Future<void> onUserClickYesToUseBiometric(BuildContext context) async {
    bool isAuthByBiometrics =
        await BiometricAuthHelper.instance.authenticateWithBiometrics();
    if (isAuthByBiometrics && context.mounted) {
      if (isPolitician == true) {
        showPoliticalSheet(context);
      } else {
        showSuccessSheet(context).then((value) {
          Future.delayed(const Duration(seconds: 2), () {
            AutoRouter.of(context).push(HomeRoute(index: 0));
          });

          /// then continue to home and integrate Apis
        });

        /// then continue to home and integrate Apis
      }
    } else {
      /// handle on user cancel biometric
      AppSnackBar.showErrorSnackBar(
          error: CustomError(msg: "Biometric failed"));
    }
  }

  Future<bool> checkIfUserHasEnableBiometricOnHisDevice(
      BuildContext context) async {
    var hasBiometric =
        await BiometricAuthHelper.instance.isBiometricAvailable();
    isBiometricAllowedCubit.onUpdateData(hasBiometric);
    return hasBiometric;
  }

  Future<void> getAvailableBiometricType(BuildContext context) async {
    var biometricType = await BiometricAuthHelper.instance.getBiometricType();
    biometricTypeCubit.onUpdateData(biometricType);
  }

  Future<void> showSuccessSheet(BuildContext context) async {
    AppBottomSheets.showSuccessBottomSheet(
        context: context,
        message: "تم تسجيلك بنجاح",
        isDismissible: true,
        onDismiss: () {
          AutoRouter.of(context).push(HomeRoute(index: 0));
        });
  }

  Future<void> showPoliticalSheet(BuildContext context) async {
    AppBottomSheets.showPoliticalBottomSheet(
      context: context,
      isDismissible: false,
      onDismiss: () {},
    );
  }
}
