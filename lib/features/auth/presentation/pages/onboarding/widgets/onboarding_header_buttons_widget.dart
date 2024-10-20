part of 'onboarding_widgets_imports.dart';

class OnboardingHeaderButtonsWidget extends StatelessWidget {
  final OnboardingController controller;

  const OnboardingHeaderButtonsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: ()=>AutoRouter.of(context).pushAndPopUntil(const EnterPhoneRoute(), predicate: (o)=>false),
          child: Text(Translate.s.skip,
              style: AppTextStyle.s16_w500(color: context.colors.primary)),
        ),
        GestureDetector(
            onTap: ()=>getIt<Utilities>().changeLanguage(lang == 'en' ? 'ar' : 'en', context),
            child: Text(lang.toUpperCase(),
                style: AppTextStyle.s16_w500(color: context.colors.primary))),
      ],
    );
  }
}
