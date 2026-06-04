import 'package:auto_route/auto_route.dart';

import '../../../../../core/routes/router_imports.gr.dart';

var authRoute = <AutoRoute>[
  AdaptiveRoute(page: LoginRoute.page),
  AdaptiveRoute(page: CompleteProfileRoute.page),
  AdaptiveRoute(page: BuyerSuccessRoute.page),
];
