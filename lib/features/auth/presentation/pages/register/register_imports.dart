import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/app_bottom_sheets.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/terms_and_conditions_sheet_view.dart';
import 'package:flutter_tdd/core/widgets/custom_back_button_widget.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/register/widgets/register_widgets_imports.dart';

import '../../../../../core/constants/CustomButtonAnimation.dart';
import '../../../../../core/constants/gaps.dart';
import '../../../../../core/routes/router_imports.gr.dart';
import '../../../../../core/theme/text/app_text_style.dart';
import '../../../../../core/widgets/auth_scaffold_widget.dart';

part 'register.dart';
part 'register_controller.dart';