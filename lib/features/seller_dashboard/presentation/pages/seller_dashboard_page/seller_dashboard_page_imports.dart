import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/storage_helper.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/chart_period_cubit/chart_period_cubit.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/dashboard_bloc/seller_dashboard_bloc.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/seller_bottom_nav_widget.dart';
import 'package:flutter_tdd/features/seller_products/presentation/pages/seller_products_page/seller_products_page_imports.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_all_orders_page/seller_all_orders_page_imports.dart';
import 'package:flutter_tdd/features/seller_profile/presentation/pages/seller_profile_page/seller_profile_page_imports.dart';

import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_dashboard_page/widgets/seller_dashboard_page_widgets_imports.dart';

part 'seller_dashboard_page.dart';
part 'seller_dashboard_page_controller.dart';
