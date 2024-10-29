import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/auth_scaffold_widget.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/nafath/widgets/nafath_widget_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/pin_code/pin_code_imports.dart';

import '../../../../../core/constants/gaps.dart';
import '../../../../../core/routes/router_imports.gr.dart';
import '../../../../../core/widgets/custom_back_button_widget.dart';
import '../../../../../res.dart';

part 'nafath.dart';
part 'nafath_controller.dart';