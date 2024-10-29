import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/LoadingButton.dart';
import 'package:flutter_tdd/core/widgets/custom_drop_down_widget.dart';
import 'package:flutter_tdd/core/widgets/disable_widget.dart';

import '../../../../../../core/bloc/generic_cubit/generic_cubit.dart';
import '../../../../../../core/localization/translate.dart';
import '../../../../../../core/widgets/GenericTextField.dart';
import '../../../../../../core/widgets/custom_field_header_text.dart';
import '../../../../../../res.dart';
import '../register_imports.dart';

part 'register_button_widget.dart';
part 'register_fields_widget.dart';