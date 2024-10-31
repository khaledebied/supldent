import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/CustomButtonAnimation.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/auth_scaffold_widget.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/pages/forget_id_page/forget_id_page_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/pages/forget_otp/forget_otp_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/pages/forget_phone_page/forget_phone_page_imports.dart';

import '../../../../../core/bloc/generic_cubit/generic_cubit.dart';
import '../../../../../core/constants/gaps.dart';
import '../../../../../core/theme/text/app_text_style.dart';
import '../../../../../core/widgets/custom_back_button_widget.dart';

part 'forget_password.dart';
part 'forget_password_controller.dart';