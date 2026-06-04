part of 'onboarding_page_imports.dart';

class OnboardingPageController {
  late final OnboardingCubit cubit;
  late final PageController pageController;

  static const int slideCount = 3;

  void init() {
    cubit = getIt<OnboardingCubit>();
    pageController = PageController();
  }

  void onPageChanged(int index) {
    cubit.goToPage(index);
  }

  void navigateNext(int currentPage) {
    if (currentPage < slideCount - 1) {
      cubit.goToPage(currentPage + 1);
    } else {
      cubit.completeOnboarding();
    }
  }

  void skip() {
    cubit.completeOnboarding();
  }

  Future<void> navigateBack(int currentPage) async {
    if (currentPage == 0) {
      await SystemNavigator.pop();
    } else {
      cubit.goToPage(currentPage - 1);
    }
  }

  void onComplete(BuildContext context) {
    context.router.replaceAll([const RoleSelectionRoute()]);
  }

  void dispose() {
    pageController.dispose();
    cubit.close();
  }
}
