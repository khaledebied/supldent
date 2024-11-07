import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/enter_phone/enter_phone_imports.dart';

import '../../../../../core/bloc/generic_cubit/generic_cubit.dart';
import '../../../../../core/errors/custom_error.dart';
import '../../../../../core/helpers/app_snack_bar_service.dart';
import '../../../../../core/helpers/biometric_auth_helper.dart';
import '../../../../../core/widgets/bottom_sheet_views/app_bottom_sheets.dart';
import '../../../../../core/widgets/pin_code/custom_pin_code_imports.dart';

part 'pin_code_register.dart';
part 'pin_code_register_controller.dart';