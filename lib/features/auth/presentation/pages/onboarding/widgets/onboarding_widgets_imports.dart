import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/file_service.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/onboarding/onboarding_imports.dart';

import '../../../../../../core/helpers/animation_container.dart';
import '../../../../../../core/helpers/utilities.dart';
import '../../../../../../core/routes/router_imports.gr.dart';
import '../../../../../../res.dart';

part 'onboarding_first_page.dart';
part 'onboarding_second_page.dart';
part 'onboarding_footer_buttons_widget.dart';
part 'onboarding_header_buttons_widget.dart';
part 'page_indicator_widget.dart';
part 'second_page_item_widget.dart';