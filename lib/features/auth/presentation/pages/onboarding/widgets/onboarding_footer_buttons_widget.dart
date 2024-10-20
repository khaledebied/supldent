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
        width: 210.w,
        decoration:  BoxDecoration(
          color: context.colors.primary,
          borderRadius: const BorderRadius.all(
            Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                isLastPage
                    ? Translate.s.startJourney
                    : Translate.s.next,
                style: AppTextStyle.s16_w700(color: context.colors.white)
            ),
            Transform.flip(
              flipX: lang == 'en'
                  ? true
                  : false,
              child: Image.asset(Res.arrowBack,width: 16.w,height: 16.w,),
            ),
          ],
        ),
      ),
    );
  }
}