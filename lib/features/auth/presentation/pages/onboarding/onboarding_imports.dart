import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/features/auth/domain/models/onboarding_item_model.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/onboarding/widgets/onboarding_widgets_imports.dart';

import '../../../../../core/widgets/blurred_background.dart';
import '../../../../../res.dart';

part 'onboarding.dart';
part 'onboarding_controller.dart';