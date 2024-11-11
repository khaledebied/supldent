import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

import '../../res.dart';

class CustomBackButtonWidget extends StatelessWidget {
  final Function() onTap;
  final Color? color;
  const CustomBackButtonWidget({super.key, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return Transform.flip(
      flipX: lang == 'ar'
          ? false
          : true,
      child: IconButton(
          padding: const EdgeInsetsDirectional.only(end: 20,top: 10, start: 15),
          alignment: AlignmentDirectional.topStart,
          onPressed: onTap,
          icon:
          SvgPicture.asset(Res.arrowBackSVG, width: 20.r, height: 20.r, color: color ?? context.colors.primary)),
    );
  }
}
