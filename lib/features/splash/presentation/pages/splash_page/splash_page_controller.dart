part of 'splash_page_imports.dart';

class SplashPageController {
  late final SplashCubit cubit;

  void init() {
    cubit = getIt<SplashCubit>();
    cubit.initialize();
  }

  void onStatusChanged(BuildContext context, SplashStatus status) {
    switch (status) {
      case SplashStatus.navigateToOnboarding:
        context.router.replaceAll([const OnboardingRoute()]);
      case SplashStatus.navigateToRoleSelection:
        context.router.replaceAll([const RoleSelectionRoute()]);
      case SplashStatus.navigateToHome:
        context.router.replaceAll([const BuyerHomeRoute()]);
      case SplashStatus.navigateToSellerDashboard:
        context.router.replaceAll([const SellerDashboardRoute()]);
      case SplashStatus.navigateToSellerPending:
        context.router.replaceAll([const SellerPendingRoute()]);
      case SplashStatus.maintenance:
        context.router.replaceAll([const MaintenanceRoute()]);
      case SplashStatus.initial:
      case SplashStatus.loading:
        break;
    }
  }

  void dispose() {
    cubit.close();
  }
}
