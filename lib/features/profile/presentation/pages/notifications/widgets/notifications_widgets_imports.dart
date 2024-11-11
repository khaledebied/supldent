

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/profile/domain/models/notification_domain.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/notifications/notifications_imports.dart';
import 'package:readmore/readmore.dart';

import '../../../../../../core/constants/gaps.dart';

part 'notification_item_widget.dart';
part 'notification_list_widget.dart';