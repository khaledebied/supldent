// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i14;
import 'package:flutter/material.dart' as _i15;
import 'package:flutter_tdd/core/enums/user_role.dart' as _i16;
import 'package:flutter_tdd/features/auth/presentation/pages/buyer_success/buyer_success_page_imports.dart'
    as _i1;
import 'package:flutter_tdd/features/auth/presentation/pages/complete_profile/complete_profile_page_imports.dart'
    as _i2;
import 'package:flutter_tdd/features/auth/presentation/pages/login/login_page_imports.dart'
    as _i4;
import 'package:flutter_tdd/features/home/presentation/pages/home_page/home_page_imports.dart'
    as _i3;
import 'package:flutter_tdd/features/maintenance/presentation/pages/maintenance_page/maintenance_page_imports.dart'
    as _i5;
import 'package:flutter_tdd/features/onboarding/presentation/pages/onboarding_page/onboarding_page_imports.dart'
    as _i6;
import 'package:flutter_tdd/features/onboarding/presentation/pages/role_selection_page/role_selection_page_imports.dart'
    as _i7;
import 'package:flutter_tdd/features/seller/presentation/pages/seller_pending_page/seller_pending_page_imports.dart'
    as _i12;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_all_orders_page/seller_all_orders_page_imports.dart'
    as _i8;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_all_pending_orders_page/seller_all_pending_orders_page_imports.dart'
    as _i9;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_dashboard_page/seller_dashboard_page_imports.dart'
    as _i10;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_low_stock_page/seller_low_stock_page_imports.dart'
    as _i11;
import 'package:flutter_tdd/features/splash/presentation/pages/splash_page/splash_page_imports.dart'
    as _i13;

abstract class $AppRouter extends _i14.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i14.PageFactory> pagesMap = {
    BuyerSuccessRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.BuyerSuccessPage(),
      );
    },
    CompleteProfileRoute.name: (routeData) {
      final args = routeData.argsAs<CompleteProfileRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.CompleteProfilePage(
          key: args.key,
          role: args.role,
        ),
      );
    },
    HomeRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.HomePage(),
      );
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>();
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i4.LoginPage(
          key: args.key,
          role: args.role,
        ),
      );
    },
    MaintenanceRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.MaintenancePage(),
      );
    },
    OnboardingRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i6.OnboardingPage(),
      );
    },
    RoleSelectionRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i7.RoleSelectionPage(),
      );
    },
    SellerAllOrdersRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i8.SellerAllOrdersPage(),
      );
    },
    SellerAllPendingOrdersRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i9.SellerAllPendingOrdersPage(),
      );
    },
    SellerDashboardRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i10.SellerDashboardPage(),
      );
    },
    SellerLowStockRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i11.SellerLowStockPage(),
      );
    },
    SellerPendingRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i12.SellerPendingPage(),
      );
    },
    SplashRoute.name: (routeData) {
      return _i14.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i13.SplashPage(),
      );
    },
  };
}

/// generated route for
/// [_i1.BuyerSuccessPage]
class BuyerSuccessRoute extends _i14.PageRouteInfo<void> {
  const BuyerSuccessRoute({List<_i14.PageRouteInfo>? children})
      : super(
          BuyerSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'BuyerSuccessRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i2.CompleteProfilePage]
class CompleteProfileRoute
    extends _i14.PageRouteInfo<CompleteProfileRouteArgs> {
  CompleteProfileRoute({
    _i15.Key? key,
    required _i16.UserRole role,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          CompleteProfileRoute.name,
          args: CompleteProfileRouteArgs(
            key: key,
            role: role,
          ),
          initialChildren: children,
        );

  static const String name = 'CompleteProfileRoute';

  static const _i14.PageInfo<CompleteProfileRouteArgs> page =
      _i14.PageInfo<CompleteProfileRouteArgs>(name);
}

class CompleteProfileRouteArgs {
  const CompleteProfileRouteArgs({
    this.key,
    required this.role,
  });

  final _i15.Key? key;

  final _i16.UserRole role;

  @override
  String toString() {
    return 'CompleteProfileRouteArgs{key: $key, role: $role}';
  }
}

/// generated route for
/// [_i3.HomePage]
class HomeRoute extends _i14.PageRouteInfo<void> {
  const HomeRoute({List<_i14.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i4.LoginPage]
class LoginRoute extends _i14.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i15.Key? key,
    required _i16.UserRole role,
    List<_i14.PageRouteInfo>? children,
  }) : super(
          LoginRoute.name,
          args: LoginRouteArgs(
            key: key,
            role: role,
          ),
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const _i14.PageInfo<LoginRouteArgs> page =
      _i14.PageInfo<LoginRouteArgs>(name);
}

class LoginRouteArgs {
  const LoginRouteArgs({
    this.key,
    required this.role,
  });

  final _i15.Key? key;

  final _i16.UserRole role;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, role: $role}';
  }
}

/// generated route for
/// [_i5.MaintenancePage]
class MaintenanceRoute extends _i14.PageRouteInfo<void> {
  const MaintenanceRoute({List<_i14.PageRouteInfo>? children})
      : super(
          MaintenanceRoute.name,
          initialChildren: children,
        );

  static const String name = 'MaintenanceRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i6.OnboardingPage]
class OnboardingRoute extends _i14.PageRouteInfo<void> {
  const OnboardingRoute({List<_i14.PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i7.RoleSelectionPage]
class RoleSelectionRoute extends _i14.PageRouteInfo<void> {
  const RoleSelectionRoute({List<_i14.PageRouteInfo>? children})
      : super(
          RoleSelectionRoute.name,
          initialChildren: children,
        );

  static const String name = 'RoleSelectionRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i8.SellerAllOrdersPage]
class SellerAllOrdersRoute extends _i14.PageRouteInfo<void> {
  const SellerAllOrdersRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SellerAllOrdersRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerAllOrdersRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i9.SellerAllPendingOrdersPage]
class SellerAllPendingOrdersRoute extends _i14.PageRouteInfo<void> {
  const SellerAllPendingOrdersRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SellerAllPendingOrdersRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerAllPendingOrdersRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i10.SellerDashboardPage]
class SellerDashboardRoute extends _i14.PageRouteInfo<void> {
  const SellerDashboardRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SellerDashboardRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerDashboardRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i11.SellerLowStockPage]
class SellerLowStockRoute extends _i14.PageRouteInfo<void> {
  const SellerLowStockRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SellerLowStockRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerLowStockRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i12.SellerPendingPage]
class SellerPendingRoute extends _i14.PageRouteInfo<void> {
  const SellerPendingRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SellerPendingRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerPendingRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}

/// generated route for
/// [_i13.SplashPage]
class SplashRoute extends _i14.PageRouteInfo<void> {
  const SplashRoute({List<_i14.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const _i14.PageInfo<void> page = _i14.PageInfo<void>(name);
}
