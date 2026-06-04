import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var onboardingRoute = <AutoRoute>[
  AdaptiveRoute(page: OnboardingRoute.page),
  AdaptiveRoute(page: RoleSelectionRoute.page),
];
