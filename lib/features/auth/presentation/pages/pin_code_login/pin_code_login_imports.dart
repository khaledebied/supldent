import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/errors/custom_error.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/biometric_auth_helper.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';

import '../../../../../core/widgets/pin_code/custom_pin_code_imports.dart';

part 'pin_code_login.dart';
part 'pin_code_login_controller.dart';