part of 'onboarding_widgets_imports.dart';

class OnboardingSecondPage extends StatelessWidget {
  final OnboardingController controller ;
  const OnboardingSecondPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Gaps.vGap32,
          AnimationContainer(
              index:1,
              vertical: false,
              duration: const Duration(milliseconds: 400),
              child: SvgPicture.asset(Res.startTwo,width: 256,height: 310,)),
          Gaps.vGap32,
          ...List.generate(controller.secondOnboardingPageItems.length, (index) => SecondPageItemWidget(
            image: controller.secondOnboardingPageItems[index].image,
            title: controller.secondOnboardingPageItems[index].title,
            index: index,
          )),
        ],
      ),
    );
  }
}
