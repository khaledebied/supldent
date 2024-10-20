part of 'onboarding_imports.dart';

class OnboardingController {
  PageController pageController = PageController();
  GenericBloc<int> currentPage = GenericBloc<int>(0);

  void nextPage() {
    pageController.nextPage(
        duration: const Duration(milliseconds: 400), curve: Curves.ease);
  }

  List<OnBoardingItemModel> secondOnboardingPageItems = [
    OnBoardingItemModel(
        title: "بتنفيذ آلي وسهل وبدون إرفاق أي مستندات", image: Res.deadline),
    OnBoardingItemModel(
        title: "تمويل و استثمار متوافق مع الشريعة الإسلامية 100%",
        image: Res.shari3a),
    OnBoardingItemModel(
        title: "مصرح من البنك المركزي السعودي تحت البيئة التجريبية التشريعية",
        image: Res.centerBank),
  ];
}
