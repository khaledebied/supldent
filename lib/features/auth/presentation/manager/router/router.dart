import 'package:auto_route/auto_route.dart';

import '../../../../../core/routes/router_imports.gr.dart';

var authRoute = [
  AdaptiveRoute(page: EnterPhoneRoute.page,),
  AdaptiveRoute(page: OnboardingRoute.page),
  AdaptiveRoute(page: OtpRoute.page),
  AdaptiveRoute(page: RegisterRoute.page),
  AdaptiveRoute(page: NafathRoute.page),
  AdaptiveRoute(page: ForgetPasswordRoute.page),
  AdaptiveRoute(page: PinCodeLoginRoute.page),
];