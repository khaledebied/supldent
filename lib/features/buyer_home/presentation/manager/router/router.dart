import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var buyerHomeRoute = <AutoRoute>[
  AdaptiveRoute(page: BuyerHomeRoute.page),
  AdaptiveRoute(page: CategoriesRoute.page),
];
