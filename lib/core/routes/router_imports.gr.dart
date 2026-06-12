// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i25;
import 'package:flutter/material.dart' as _i26;
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart' as _i29;
import 'package:flutter_tdd/core/enums/user_role.dart' as _i28;
import 'package:flutter_tdd/features/auth/presentation/pages/buyer_success/buyer_success_page_imports.dart'
    as _i5;
import 'package:flutter_tdd/features/auth/presentation/pages/complete_profile/complete_profile_page_imports.dart'
    as _i7;
import 'package:flutter_tdd/features/auth/presentation/pages/login/login_page_imports.dart'
    as _i10;
import 'package:flutter_tdd/features/home/presentation/pages/home_page/home_page_imports.dart'
    as _i9;
import 'package:flutter_tdd/features/maintenance/presentation/pages/maintenance_page/maintenance_page_imports.dart'
    as _i11;
import 'package:flutter_tdd/features/notifications/presentation/pages/notifications_page/notifications_page_imports.dart'
    as _i12;
import 'package:flutter_tdd/features/onboarding/presentation/pages/onboarding_page/onboarding_page_imports.dart'
    as _i14;
import 'package:flutter_tdd/features/onboarding/presentation/pages/role_selection_page/role_selection_page_imports.dart'
    as _i16;
import 'package:flutter_tdd/features/seller/presentation/pages/seller_pending_page/seller_pending_page_imports.dart'
    as _i21;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/order_details_page/order_details_page_imports.dart'
    as _i15;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_all_orders_page/seller_all_orders_page_imports.dart'
    as _i17;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_all_pending_orders_page/seller_all_pending_orders_page_imports.dart'
    as _i18;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_dashboard_page/seller_dashboard_page_imports.dart'
    as _i19;
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_low_stock_page/seller_low_stock_page_imports.dart'
    as _i20;
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart'
    as _i27;
import 'package:flutter_tdd/features/seller_products/presentation/pages/add_edit_product_page/add_edit_product_page_imports.dart'
    as _i2;
import 'package:flutter_tdd/features/seller_products/presentation/pages/bulk_import_page/bulk_import_page_imports.dart'
    as _i4;
import 'package:flutter_tdd/features/seller_products/presentation/pages/seller_products_page/seller_products_page_imports.dart'
    as _i22;
import 'package:flutter_tdd/features/seller_profile/presentation/pages/about_app_page/about_app_page_imports.dart'
    as _i1;
import 'package:flutter_tdd/features/seller_profile/presentation/pages/app_settings_page/app_settings_page_imports.dart'
    as _i3;
import 'package:flutter_tdd/features/seller_profile/presentation/pages/change_password_page/change_password_page_imports.dart'
    as _i6;
import 'package:flutter_tdd/features/seller_profile/presentation/pages/edit_profile_page/edit_profile_page_imports.dart'
    as _i8;
import 'package:flutter_tdd/features/seller_profile/presentation/pages/notifications_settings_page/notifications_settings_page_imports.dart'
    as _i13;
import 'package:flutter_tdd/features/seller_profile/presentation/pages/seller_profile_page/seller_profile_page_imports.dart'
    as _i23;
import 'package:flutter_tdd/features/splash/presentation/pages/splash_page/splash_page_imports.dart'
    as _i24;
import 'package:flutter_tdd/features/seller_inventory/presentation/pages/seller_inventory_page/seller_inventory_page_imports.dart'
    as _i30;
import 'package:flutter_tdd/features/seller_payouts/presentation/pages/seller_payouts_page/seller_payouts_page_imports.dart'
    as _i31;
import 'package:flutter_tdd/features/buyer_home/presentation/pages/buyer_home_page/buyer_home_page_imports.dart'
    as _i32;
import 'package:flutter_tdd/features/catalog/presentation/pages/catalog_page/catalog_page_widgets_imports.dart'
    as _i33;
import 'package:flutter_tdd/features/catalog/presentation/pages/search_page/search_page_imports.dart'
    as _i34;
import 'package:flutter_tdd/features/buyer_home/presentation/pages/categories_page/categories_page_imports.dart'
    as _i35;
import 'package:flutter_tdd/features/buyer_home/domain/entity/category_entity.dart'
    as _i36;

abstract class $AppRouter extends _i25.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i25.PageFactory> pagesMap = {
    AboutAppRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.AboutAppPage(),
      );
    },
    AddEditProductRoute.name: (routeData) {
      final args = routeData.argsAs<AddEditProductRouteArgs>(
          orElse: () => const AddEditProductRouteArgs());
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i2.AddEditProductPage(
          key: args.key,
          product: args.product,
        ),
      );
    },
    AppSettingsRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.AppSettingsPage(),
      );
    },
    BulkImportRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i4.BulkImportPage(),
      );
    },
    BuyerSuccessRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.BuyerSuccessPage(),
      );
    },
    ChangePasswordRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i6.ChangePasswordPage(),
      );
    },
    CompleteProfileRoute.name: (routeData) {
      final args = routeData.argsAs<CompleteProfileRouteArgs>();
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i7.CompleteProfilePage(
          key: args.key,
          role: args.role,
        ),
      );
    },
    EditProfileRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i8.EditProfilePage(),
      );
    },
    HomeRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i9.HomePage(),
      );
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>();
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i10.LoginPage(
          key: args.key,
          role: args.role,
        ),
      );
    },
    MaintenanceRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i11.MaintenancePage(),
      );
    },
    NotificationsRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i12.NotificationsPage(),
      );
    },
    NotificationsSettingsRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i13.NotificationsSettingsPage(),
      );
    },
    OnboardingRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i14.OnboardingPage(),
      );
    },
    OrderDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<OrderDetailsRouteArgs>();
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i15.OrderDetailsPage(
          key: args.key,
          orderId: args.orderId,
        ),
      );
    },
    RoleSelectionRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i16.RoleSelectionPage(),
      );
    },
    SellerAllOrdersRoute.name: (routeData) {
      final args = routeData.argsAs<SellerAllOrdersRouteArgs>(
          orElse: () => const SellerAllOrdersRouteArgs());
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i17.SellerAllOrdersPage(
          key: args.key,
          isEmbedded: args.isEmbedded,
          newOrdersCountCubit: args.newOrdersCountCubit,
        ),
      );
    },
    SellerAllPendingOrdersRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i18.SellerAllPendingOrdersPage(),
      );
    },
    SellerDashboardRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i19.SellerDashboardPage(),
      );
    },
    SellerLowStockRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i20.SellerLowStockPage(),
      );
    },
    SellerPendingRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i21.SellerPendingPage(),
      );
    },
    SellerProductsRoute.name: (routeData) {
      final args = routeData.argsAs<SellerProductsRouteArgs>(
          orElse: () => const SellerProductsRouteArgs());
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i22.SellerProductsPage(
          key: args.key,
          showBack: args.showBack,
        ),
      );
    },
    SellerProfileRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i23.SellerProfilePage(),
      );
    },
    SplashRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i24.SplashPage(),
      );
    },
    SellerInventoryRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i30.SellerInventoryPage(),
      );
    },
    SellerPayoutsRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i31.SellerPayoutsPage(),
      );
    },
    BuyerHomeRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i32.BuyerHomePage(),
      );
    },
    CatalogRoute.name: (routeData) {
      final args = routeData.argsAs<CatalogRouteArgs>(
          orElse: () => const CatalogRouteArgs());
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i33.CatalogPage(
          key: args.key,
          categoryId: args.categoryId,
          categoryTitle: args.categoryTitle,
        ),
      );
    },
    SearchRoute.name: (routeData) {
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i34.SearchPage(),
      );
    },
    CategoriesRoute.name: (routeData) {
      final args = routeData.argsAs<CategoriesRouteArgs>();
      return _i25.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i35.CategoriesPage(
          key: args.key,
          categories: args.categories,
        ),
      );
    },
  };
}

/// generated route for
/// [_i1.AboutAppPage]
class AboutAppRoute extends _i25.PageRouteInfo<void> {
  const AboutAppRoute({List<_i25.PageRouteInfo>? children})
      : super(
          AboutAppRoute.name,
          initialChildren: children,
        );

  static const String name = 'AboutAppRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i2.AddEditProductPage]
class AddEditProductRoute extends _i25.PageRouteInfo<AddEditProductRouteArgs> {
  AddEditProductRoute({
    _i26.Key? key,
    _i27.SellerProductEntity? product,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          AddEditProductRoute.name,
          args: AddEditProductRouteArgs(
            key: key,
            product: product,
          ),
          initialChildren: children,
        );

  static const String name = 'AddEditProductRoute';

  static const _i25.PageInfo<AddEditProductRouteArgs> page =
      _i25.PageInfo<AddEditProductRouteArgs>(name);
}

class AddEditProductRouteArgs {
  const AddEditProductRouteArgs({
    this.key,
    this.product,
  });

  final _i26.Key? key;

  final _i27.SellerProductEntity? product;

  @override
  String toString() {
    return 'AddEditProductRouteArgs{key: $key, product: $product}';
  }
}

/// generated route for
/// [_i3.AppSettingsPage]
class AppSettingsRoute extends _i25.PageRouteInfo<void> {
  const AppSettingsRoute({List<_i25.PageRouteInfo>? children})
      : super(
          AppSettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'AppSettingsRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i4.BulkImportPage]
class BulkImportRoute extends _i25.PageRouteInfo<void> {
  const BulkImportRoute({List<_i25.PageRouteInfo>? children})
      : super(
          BulkImportRoute.name,
          initialChildren: children,
        );

  static const String name = 'BulkImportRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i5.BuyerSuccessPage]
class BuyerSuccessRoute extends _i25.PageRouteInfo<void> {
  const BuyerSuccessRoute({List<_i25.PageRouteInfo>? children})
      : super(
          BuyerSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'BuyerSuccessRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i6.ChangePasswordPage]
class ChangePasswordRoute extends _i25.PageRouteInfo<void> {
  const ChangePasswordRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ChangePasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ChangePasswordRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i7.CompleteProfilePage]
class CompleteProfileRoute
    extends _i25.PageRouteInfo<CompleteProfileRouteArgs> {
  CompleteProfileRoute({
    _i26.Key? key,
    required _i28.UserRole role,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          CompleteProfileRoute.name,
          args: CompleteProfileRouteArgs(
            key: key,
            role: role,
          ),
          initialChildren: children,
        );

  static const String name = 'CompleteProfileRoute';

  static const _i25.PageInfo<CompleteProfileRouteArgs> page =
      _i25.PageInfo<CompleteProfileRouteArgs>(name);
}

class CompleteProfileRouteArgs {
  const CompleteProfileRouteArgs({
    this.key,
    required this.role,
  });

  final _i26.Key? key;

  final _i28.UserRole role;

  @override
  String toString() {
    return 'CompleteProfileRouteArgs{key: $key, role: $role}';
  }
}

/// generated route for
/// [_i8.EditProfilePage]
class EditProfileRoute extends _i25.PageRouteInfo<void> {
  const EditProfileRoute({List<_i25.PageRouteInfo>? children})
      : super(
          EditProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'EditProfileRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i9.HomePage]
class HomeRoute extends _i25.PageRouteInfo<void> {
  const HomeRoute({List<_i25.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i10.LoginPage]
class LoginRoute extends _i25.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i26.Key? key,
    required _i28.UserRole role,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          LoginRoute.name,
          args: LoginRouteArgs(
            key: key,
            role: role,
          ),
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const _i25.PageInfo<LoginRouteArgs> page =
      _i25.PageInfo<LoginRouteArgs>(name);
}

class LoginRouteArgs {
  const LoginRouteArgs({
    this.key,
    required this.role,
  });

  final _i26.Key? key;

  final _i28.UserRole role;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, role: $role}';
  }
}

/// generated route for
/// [_i11.MaintenancePage]
class MaintenanceRoute extends _i25.PageRouteInfo<void> {
  const MaintenanceRoute({List<_i25.PageRouteInfo>? children})
      : super(
          MaintenanceRoute.name,
          initialChildren: children,
        );

  static const String name = 'MaintenanceRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i12.NotificationsPage]
class NotificationsRoute extends _i25.PageRouteInfo<void> {
  const NotificationsRoute({List<_i25.PageRouteInfo>? children})
      : super(
          NotificationsRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationsRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i13.NotificationsSettingsPage]
class NotificationsSettingsRoute extends _i25.PageRouteInfo<void> {
  const NotificationsSettingsRoute({List<_i25.PageRouteInfo>? children})
      : super(
          NotificationsSettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationsSettingsRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i14.OnboardingPage]
class OnboardingRoute extends _i25.PageRouteInfo<void> {
  const OnboardingRoute({List<_i25.PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i15.OrderDetailsPage]
class OrderDetailsRoute extends _i25.PageRouteInfo<OrderDetailsRouteArgs> {
  OrderDetailsRoute({
    _i26.Key? key,
    required String orderId,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          OrderDetailsRoute.name,
          args: OrderDetailsRouteArgs(
            key: key,
            orderId: orderId,
          ),
          initialChildren: children,
        );

  static const String name = 'OrderDetailsRoute';

  static const _i25.PageInfo<OrderDetailsRouteArgs> page =
      _i25.PageInfo<OrderDetailsRouteArgs>(name);
}

class OrderDetailsRouteArgs {
  const OrderDetailsRouteArgs({
    this.key,
    required this.orderId,
  });

  final _i26.Key? key;

  final String orderId;

  @override
  String toString() {
    return 'OrderDetailsRouteArgs{key: $key, orderId: $orderId}';
  }
}

/// generated route for
/// [_i16.RoleSelectionPage]
class RoleSelectionRoute extends _i25.PageRouteInfo<void> {
  const RoleSelectionRoute({List<_i25.PageRouteInfo>? children})
      : super(
          RoleSelectionRoute.name,
          initialChildren: children,
        );

  static const String name = 'RoleSelectionRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i17.SellerAllOrdersPage]
class SellerAllOrdersRoute
    extends _i25.PageRouteInfo<SellerAllOrdersRouteArgs> {
  SellerAllOrdersRoute({
    _i26.Key? key,
    bool isEmbedded = false,
    _i29.GenericBloc<int>? newOrdersCountCubit,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          SellerAllOrdersRoute.name,
          args: SellerAllOrdersRouteArgs(
            key: key,
            isEmbedded: isEmbedded,
            newOrdersCountCubit: newOrdersCountCubit,
          ),
          initialChildren: children,
        );

  static const String name = 'SellerAllOrdersRoute';

  static const _i25.PageInfo<SellerAllOrdersRouteArgs> page =
      _i25.PageInfo<SellerAllOrdersRouteArgs>(name);
}

class SellerAllOrdersRouteArgs {
  const SellerAllOrdersRouteArgs({
    this.key,
    this.isEmbedded = false,
    this.newOrdersCountCubit,
  });

  final _i26.Key? key;

  final bool isEmbedded;

  final _i29.GenericBloc<int>? newOrdersCountCubit;

  @override
  String toString() {
    return 'SellerAllOrdersRouteArgs{key: $key, isEmbedded: $isEmbedded, newOrdersCountCubit: $newOrdersCountCubit}';
  }
}

/// generated route for
/// [_i18.SellerAllPendingOrdersPage]
class SellerAllPendingOrdersRoute extends _i25.PageRouteInfo<void> {
  const SellerAllPendingOrdersRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerAllPendingOrdersRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerAllPendingOrdersRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i19.SellerDashboardPage]
class SellerDashboardRoute extends _i25.PageRouteInfo<void> {
  const SellerDashboardRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerDashboardRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerDashboardRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i20.SellerLowStockPage]
class SellerLowStockRoute extends _i25.PageRouteInfo<void> {
  const SellerLowStockRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerLowStockRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerLowStockRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i21.SellerPendingPage]
class SellerPendingRoute extends _i25.PageRouteInfo<void> {
  const SellerPendingRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerPendingRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerPendingRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i22.SellerProductsPage]
class SellerProductsRoute extends _i25.PageRouteInfo<SellerProductsRouteArgs> {
  SellerProductsRoute({
    _i26.Key? key,
    bool showBack = true,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          SellerProductsRoute.name,
          args: SellerProductsRouteArgs(
            key: key,
            showBack: showBack,
          ),
          initialChildren: children,
        );

  static const String name = 'SellerProductsRoute';

  static const _i25.PageInfo<SellerProductsRouteArgs> page =
      _i25.PageInfo<SellerProductsRouteArgs>(name);
}

class SellerProductsRouteArgs {
  const SellerProductsRouteArgs({
    this.key,
    this.showBack = true,
  });

  final _i26.Key? key;

  final bool showBack;

  @override
  String toString() {
    return 'SellerProductsRouteArgs{key: $key, showBack: $showBack}';
  }
}

/// generated route for
/// [_i23.SellerProfilePage]
class SellerProfileRoute extends _i25.PageRouteInfo<void> {
  const SellerProfileRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerProfileRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i24.SplashPage]
class SplashRoute extends _i25.PageRouteInfo<void> {
  const SplashRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i30.SellerInventoryPage]
class SellerInventoryRoute extends _i25.PageRouteInfo<void> {
  const SellerInventoryRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerInventoryRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerInventoryRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i31.SellerPayoutsPage]
class SellerPayoutsRoute extends _i25.PageRouteInfo<void> {
  const SellerPayoutsRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SellerPayoutsRoute.name,
          initialChildren: children,
        );

  static const String name = 'SellerPayoutsRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i32.BuyerHomePage]
class BuyerHomeRoute extends _i25.PageRouteInfo<void> {
  const BuyerHomeRoute({List<_i25.PageRouteInfo>? children})
      : super(
          BuyerHomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'BuyerHomeRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i33.CatalogPage]
class CatalogRoute extends _i25.PageRouteInfo<CatalogRouteArgs> {
  CatalogRoute({
    _i26.Key? key,
    String? categoryId,
    String? categoryTitle,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          CatalogRoute.name,
          args: CatalogRouteArgs(
            key: key,
            categoryId: categoryId,
            categoryTitle: categoryTitle,
          ),
          initialChildren: children,
        );

  static const String name = 'CatalogRoute';

  static const _i25.PageInfo<CatalogRouteArgs> page =
      _i25.PageInfo<CatalogRouteArgs>(name);
}

class CatalogRouteArgs {
  const CatalogRouteArgs({this.key, this.categoryId, this.categoryTitle});

  final _i26.Key? key;
  final String? categoryId;
  final String? categoryTitle;

  @override
  String toString() {
    return 'CatalogRouteArgs{key: $key, categoryId: $categoryId, categoryTitle: $categoryTitle}';
  }
}

/// generated route for
/// [_i34.SearchPage]
class SearchRoute extends _i25.PageRouteInfo<void> {
  const SearchRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SearchRoute.name,
          initialChildren: children,
        );

  static const String name = 'SearchRoute';

  static const _i25.PageInfo<void> page = _i25.PageInfo<void>(name);
}

/// generated route for
/// [_i35.CategoriesPage]
class CategoriesRoute extends _i25.PageRouteInfo<CategoriesRouteArgs> {
  CategoriesRoute({
    _i26.Key? key,
    required List<_i36.CategoryEntity> categories,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          CategoriesRoute.name,
          args: CategoriesRouteArgs(
            key: key,
            categories: categories,
          ),
          initialChildren: children,
        );

  static const String name = 'CategoriesRoute';

  static const _i25.PageInfo<CategoriesRouteArgs> page =
      _i25.PageInfo<CategoriesRouteArgs>(name);
}

class CategoriesRouteArgs {
  const CategoriesRouteArgs({
    this.key,
    required this.categories,
  });

  final _i26.Key? key;

  final List<_i36.CategoryEntity> categories;

  @override
  String toString() {
    return 'CategoriesRouteArgs{key: $key, categories: $categories}';
  }
}
