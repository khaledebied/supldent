import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';


var profileRoute = [
  AutoRoute(page: ProfileRoute.page),
  AutoRoute(page: ProfileDetailsRoute.page),
  AutoRoute(page: BankAccountRoute.page),
  AutoRoute(page: FaqRoute.page),
  AutoRoute(page: ContactUsRoute.page),
  AutoRoute(page: NotificationsRoute.page),
];
