part of'onboarding_widgets_imports.dart';
class OnboardingFooterButtonsWidget extends StatelessWidget {
 final Function() onTap;
 final bool isLastPage;
  const OnboardingFooterButtonsWidget({super.key, required this.onTap, required this.isLastPage,});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return InkWell(
      onTap:onTap ,
      child: Container(
        height: 45.h,
        width: 200.w,
        decoration:  BoxDecoration(
          color: context.colors.primary,
          borderRadius: const BorderRadius.all(
            Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                isLastPage
                    ? Translate.s.startJourney
                    : Translate.s.next,
                style: AppTextStyle.s14_w800(color: context.colors.white)
            ),
            Gaps.hGap10,
            Transform.flip(
              flipX: lang == 'en'
                  ? false
                  : true,
              child: SvgPicture.asset(Res.arrowBackSVG, width: 16.r, height: 16.r, color: context.colors.white),
            ),
          ],
        ),
      ),
    );
  }
}