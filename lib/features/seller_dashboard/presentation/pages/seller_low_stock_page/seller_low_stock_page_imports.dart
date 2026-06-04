import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/enums/stock_urgency_filter.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/product_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/pages/seller_low_stock_page/widgets/seller_low_stock_widgets_imports.dart';

part 'seller_low_stock_page.dart';
part 'seller_low_stock_page_controller.dart';
