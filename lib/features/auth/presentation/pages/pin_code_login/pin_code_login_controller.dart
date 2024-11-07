part of 'pin_code_login_imports.dart';

class PinCodeLoginController {
  GenericBloc<bool> isBiometricAllowedCubit = GenericBloc<bool>(false);
  GenericBloc<String> biometricTypeCubit = GenericBloc<String>("FINGERPRINT");

  Future<void> onUserClickBioMetric(BuildContext context) async {
    bool isAuthByBiometrics =
        await BiometricAuthHelper.instance.authenticateWithBiometrics();
    if (isAuthByBiometrics && context.mounted) {
      /// handle on user success biometric
      await onSuccessBiometric(context);
    }else{
      /// handle on user cancel biometric
      AppSnackBar.showErrorSnackBar(error: CustomError(msg: "Biometric failed"));
    }
  }

  Future<bool> checkIfUserHasEnableBiometricOnHisDevice(BuildContext context) async {
    var hasBiometric =
        await BiometricAuthHelper.instance.isBiometricAvailable();
    isBiometricAllowedCubit.onUpdateData(hasBiometric);
    return hasBiometric;
  }

  Future<void> getAvailableBiometricType(BuildContext context) async {
    var biometricType= await BiometricAuthHelper.instance.getBiometricType();
    biometricTypeCubit.onUpdateData(biometricType);
  }

  Future<void> onSuccessBiometric(BuildContext context) async {
   AutoRouter.of(context).push(HomeRoute(index: 0));
  }
}
