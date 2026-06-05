part of 'onboarding_page_widgets_imports.dart';

class SlideTextWidget extends StatelessWidget {
  const SlideTextWidget({
    super.key,
    required this.currentPage,
    required this.colors,
  });

  final int currentPage;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    final t = Translate.s;
    final slideTexts = [
      (title: t.onboardingSlide1Title, subtitle: t.onboardingSlide1Subtitle),
      (title: t.onboardingSlide2Title, subtitle: t.onboardingSlide2Subtitle),
      (title: t.onboardingSlide3Title, subtitle: t.onboardingSlide3Subtitle),
    ];
    final current = slideTexts[currentPage];

    return Column(
      children: [
        Text(
          current.title,
          textAlign: TextAlign.center,
          style: AppTextStyle.s22_w700(color: colors.textColor),
        ),
        SizedBox(height: 10.h),
        Text(
          current.subtitle,
          textAlign: TextAlign.center,
          style: AppTextStyle.s14_w400(color: colors.subTextGreyColor),
        ),
      ],
    );
  }
}
