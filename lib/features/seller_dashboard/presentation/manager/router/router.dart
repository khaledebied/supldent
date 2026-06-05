import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var sellerDashboardRoute = <AutoRoute>[
  AdaptiveRoute(page: SellerDashboardRoute.page),
  AdaptiveRoute(page: SellerAllOrdersRoute.page),
  AdaptiveRoute(page: SellerAllPendingOrdersRoute.page),
  AdaptiveRoute(page: SellerLowStockRoute.page),
  AdaptiveRoute(page: OrderDetailsRoute.page),
  AdaptiveRoute(page: NotificationsRoute.page),
];
