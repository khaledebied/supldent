import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_state.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/chart_period_cubit/chart_period_cubit.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/dashboard_bloc/seller_dashboard_bloc.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/kpi_card_widget.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/kpi_shimmer_widget.dart';
// ignore: unused_import — kept for other potential uses
// import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/low_stock_alert_widget.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/inventory_dashboard_section_widget.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/pending_order_card_widget.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/widgets/revenue_chart_widget.dart';

part 'dashboard_home_widget.dart';
part 'kpi_grid_widget.dart';
part 'pending_orders_section_widget.dart';
part 'recent_orders_section_widget.dart';
part 'section_header_widget.dart';
part 'seller_header_widget.dart';
part 'seller_pending_banner_widget.dart';
part 'stub_tab_widget.dart';
