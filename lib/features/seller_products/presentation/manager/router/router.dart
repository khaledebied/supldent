import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

var sellerProductsRoute = <AutoRoute>[
  AdaptiveRoute(page: SellerProductsRoute.page),
  AdaptiveRoute(page: AddEditProductRoute.page),
  AdaptiveRoute(page: BulkImportRoute.page),
];
