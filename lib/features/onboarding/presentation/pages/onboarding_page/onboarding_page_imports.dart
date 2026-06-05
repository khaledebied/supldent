import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/localization/translate.dart';

import '../../manager/onboarding_cubit/onboarding_cubit.dart';
import '../../manager/onboarding_cubit/onboarding_state.dart';
import '../../widgets/dot_indicator_widget.dart';
import '../../widgets/onboarding_slide_widget.dart';

import 'widgets/onboarding_page_widgets_imports.dart';

part 'onboarding_page.dart';
part 'onboarding_page_controller.dart';
