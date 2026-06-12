import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var catalogRoute = <AutoRoute>[
  AdaptiveRoute(page: CatalogRoute.page),
  AdaptiveRoute(page: SearchRoute.page),
];
