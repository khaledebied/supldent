part of'profile_widgets_imports.dart';
class BiometricCardWidget extends StatelessWidget {
  final ProfileController controller;
  const BiometricCardWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.bankAccountIcon,
      text: "تفعيل الدخول عبر السمات الحيوية",
      child: BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
        bloc: controller.biometricsBloc,
        builder: (context, state) {
          return CupertinoSwitch(
            value: state.data,
            onChanged: (value) => controller.biometricsBloc.onUpdateData(!state.data),
          );
        },
      ),
      onTap: () {},
    );
  }
}
