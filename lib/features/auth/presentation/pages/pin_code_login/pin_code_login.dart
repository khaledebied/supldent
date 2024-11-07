part of 'pin_code_login_imports.dart';

@RoutePage(name: "PinCodeLoginRoute")
class PinCodeLogin extends StatefulWidget {
  final String phone;

  const PinCodeLogin({super.key, required this.phone});

  @override
  State<PinCodeLogin> createState() => _PinCodeLoginState();
}

class _PinCodeLoginState extends State<PinCodeLogin> {
  PinCodeLoginController controller = PinCodeLoginController();
  @override
  void initState() {
    /// Do not forget to call storage to know if the user has stored biometric
    /// after handling it
    controller.checkIfUserHasEnableBiometricOnHisDevice(context);
    controller.getAvailableBiometricType(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc, GenericState>(
      bloc: controller.isBiometricAllowedCubit,
      builder: (context, state) {
        return CustomPinCodeWidget(
          phone: widget.phone,
          fromLogin: true,
          isBioMetricActive: state.data,
          onClickBioMetric: ()=>controller.onUserClickBioMetric(context),
          onFinishEnterPinCode: (String pinCode) {
            AutoRouter.of(context)
                .push(OtpRoute(phone: widget.phone, fromLogin: true));
          },
        );
      },
    );
  }
}
