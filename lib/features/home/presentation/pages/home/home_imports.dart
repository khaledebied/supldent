import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/custom_tab_bar/custom_tap_bar_pages.dart';
import 'package:flutter_tdd/features/home/models/home_tabs_model.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/widgets/home_widgets_imports.dart';
import 'package:flutter_tdd/features/home_investment/presentation/pages/home_investment_screen/home_investment_screen_imports.dart';
import 'package:flutter_tdd/features/home_loan/presentation/pages/home_loan_screen/home_loan_screen_imports.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/profile/profile_imports.dart';
import 'package:flutter_tdd/res.dart';

part 'home.dart';
part 'home_controller.dart';