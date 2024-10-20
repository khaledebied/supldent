part of 'onboarding_widgets_imports.dart';

class OnboardingSecondPage extends StatelessWidget {
  final OnboardingController controller ;
  const OnboardingSecondPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return Column(
      children: [
        SvgPicture.asset(Res.startTwo,width: 256,height: 300,),
        Gaps.vGap20,
        ...List.generate(controller.secondOnboardingPageItems.length, (index) => SecondPageItemWidget(
          image: controller.secondOnboardingPageItems[index].image,
          title: controller.secondOnboardingPageItems[index].title,
        )),
      ],
    );
  }
}
