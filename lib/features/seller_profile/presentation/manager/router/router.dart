import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var sellerProfileRoute = <AutoRoute>[
  AdaptiveRoute(page: SellerProfileRoute.page),
  AdaptiveRoute(page: EditProfileRoute.page),
  AdaptiveRoute(page: ChangePasswordRoute.page),
  AdaptiveRoute(page: NotificationsSettingsRoute.page),
  AdaptiveRoute(page: AppSettingsRoute.page),
  AdaptiveRoute(page: AboutAppRoute.page),
];
