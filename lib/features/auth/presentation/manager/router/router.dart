import 'package:auto_route/auto_route.dart';

import '../../../../../core/routes/router_imports.gr.dart';

var authRoute = [
  AdaptiveRoute(page: EnterPhoneRoute.page),
  AdaptiveRoute(page: OnboardingRoute.page),
  // AdaptiveRoute(page: ResetPassword.page),
  // AdaptiveRoute(page: ForgetPassword.page),
];