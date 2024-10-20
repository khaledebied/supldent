part of 'onboarding_imports.dart';

class OnboardingController {
  PageController pageController = PageController();
  GenericBloc<int> currentPage = GenericBloc<int>(0);

  void nextPage(BuildContext context) {
    if(pageController.page == 1) {
      AutoRouter.of(context).pushAndPopUntil(const EnterPhoneRoute(), predicate: (o)=>false);
    }else{
      pageController.nextPage(
          duration: const Duration(milliseconds: 400), curve: Curves.ease);
    }

  }

  List<OnBoardingItemModel> secondOnboardingPageItems = [
    OnBoardingItemModel(
        title: Translate.s.autoTrans, image: Res.deadline),
    OnBoardingItemModel(
        title: Translate.s.share3aCompliant,
        image: Res.shari3a),
    OnBoardingItemModel(
        title: Translate.s.saudiBank,
        image: Res.centerBank),
  ];
}
