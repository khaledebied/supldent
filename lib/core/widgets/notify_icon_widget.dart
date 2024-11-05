import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/notify_cubit/notify_cubit.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/notifications/notifications_imports.dart';
import 'package:flutter_tdd/res.dart';

class NotifyIconWidget extends StatelessWidget {
  const NotifyIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var count = context.watch<NotifyCubit>().state.count;
    return OpenContainer(
      closedElevation: 0,
      openElevation: 0,
      closedColor: Colors.transparent,
      openColor: Colors.white,
      middleColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 100),
      transitionType: ContainerTransitionType.fadeThrough,
      openBuilder: (context, action) => const Notifications(),
      closedBuilder: (context, action) => Badge(
        alignment: Alignment.topRight,
        isLabelVisible: count > 0,
        offset: const Offset(-2, -1),
        label: Text(
          count.toString(),
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
        child: Container(
          padding: const EdgeInsets.all(6).h,
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.circular(24).r,
          ),
          child: SvgPicture.asset(Res.notification),
        ),
      ),
    );
  }
}
