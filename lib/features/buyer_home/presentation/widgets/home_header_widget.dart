import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:intl/intl.dart';

class HomeHeaderWidget extends StatelessWidget {
  final String firstName;
  final int notificationCount;
  final VoidCallback onBellTap;

  const HomeHeaderWidget({
    super.key,
    required this.firstName,
    required this.notificationCount,
    required this.onBellTap,
  });

  String get _todayDate {
    final now = DateTime.now();
    return DateFormat('EEEE، d MMMM', 'ar').format(now);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12.h,
        bottom: 20.h,
        right: 20.w,
        left: 20.w,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.primaryLight],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'صباح الخير، $firstName 👋',
                  style: AppTextStyle.s18_w700(color: Colors.white),
                ),
                SizedBox(height: 4.h),
                Text(
                  'اليوم $_todayDate',
                  style: AppTextStyle.s12_w400(
                    color: Colors.white.withValues(alpha: 0.80),
                  ),
                ),
              ],
            ),
          ),
          _NotificationBell(
            count: notificationCount,
            onTap: onBellTap,
          ),
        ],
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _NotificationBell({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 40.r,
        height: 40.r,
        child: Stack(
          children: [
            Center(
              child: Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 26.r,
              ),
            ),
            if (count > 0)
              Positioned(
                top: 4.r,
                right: 4.r,
                child: Container(
                  width: 16.r,
                  height: 16.r,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    count > 9 ? '9+' : '$count',
                    style: AppTextStyle.s8_w400(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
