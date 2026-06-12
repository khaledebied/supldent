import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/buyer_home/domain/use_cases/add_to_cart_use_case.dart';
import 'package:flutter_tdd/features/buyer_home/domain/use_cases/get_home_use_case.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/banner_cubit/banner_cubit.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/home_bloc/home_bloc.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/home_bloc/home_state.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/widgets/buyer_bottom_nav_widget.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/pages/buyer_home_page/widgets/buyer_home_page_widgets_imports.dart';

part 'buyer_home_page.dart';
part 'buyer_home_page_controller.dart';
