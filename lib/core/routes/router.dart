part of 'router_imports.dart';

@AutoRouterConfig()
class AppRouter extends $AppRouter {
  @override
  final List<AutoRoute> routes = [
    AdaptiveRoute(page: SplashRoute.page, initial: true),
    AdaptiveRoute(page: HomeRoute.page),
    AdaptiveRoute(page: SellerDashboardRoute.page),
    AdaptiveRoute(page: SellerPendingRoute.page),
    AdaptiveRoute(page: MaintenanceRoute.page),
    ...authRoute,
    ...onboardingRoute,
    ...sellerDashboardRoute,
    ...sellerProductsRoute,
    ...sellerProfileRoute,
    ...sellerInventoryRoute,
    ...sellerPayoutsRoute,
    ...buyerHomeRoute,
    ...catalogRoute,
  ];
}
