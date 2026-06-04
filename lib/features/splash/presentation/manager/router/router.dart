import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var splashRoute = <AutoRoute>[
  AdaptiveRoute(page: SplashRoute.page, initial: true),
];
