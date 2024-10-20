part of 'onboarding_widgets_imports.dart';

class OnboardingFirstPage extends StatelessWidget {
  const OnboardingFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return SvgPicture.asset(
      lang == "ar" ? Res.startOneAR : Res.startOneEN,
    );
  }
}
