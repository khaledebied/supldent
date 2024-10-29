part of 'onboarding_widgets_imports.dart';

class OnboardingFirstPage extends StatelessWidget {
  const OnboardingFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Gaps.vGap32,
          AnimationContainer(
            index: 1,
            vertical: false,
            duration: const Duration(milliseconds: 400),
            child: SvgPicture.asset(
              lang == "ar" ? Res.startOneAR : Res.startOneEN,
            ),
          ),
          if(lang=="en")AnimationContainer(
            index: 1,
            duration: const Duration(milliseconds: 600),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.75,
              child: Text(
                Translate.s.yourPlaceToFinance,
                textAlign: TextAlign.center,
                style: AppTextStyle.s16_w700(color: context.colors.primary).copyWith(
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
