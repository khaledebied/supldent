import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

import '../manager/role_selection_cubit/role_selection_state.dart';

class RoleCardWidget extends StatelessWidget {
  const RoleCardWidget({
    super.key,
    required this.role,
    required this.isSelected,
    required this.isOtherSelected,
    required this.onTap,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.features,
  });

  final UserRole role;
  final bool isSelected;
  final bool isOtherSelected;
  final VoidCallback onTap;
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> features;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isBuyer = role == UserRole.buyer;
    final activeColor = isBuyer ? colors.secondary : colors.accent;
    final bgColor = isBuyer
        ? colors.secondary.withOpacity(0.08)
        : colors.accent.withOpacity(0.08);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: isOtherSelected ? 0.6 : 1.0,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          scale: isSelected ? 1.02 : 1.0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: isSelected ? activeColor : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48.r,
                      height: 48.r,
                      decoration: BoxDecoration(
                        color: activeColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(icon, color: activeColor, size: 24.r),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppTextStyle.s16_w700(color: colors.textColor),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            subtitle,
                            style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                ...features.map(
                  (feature) => Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_rounded, color: activeColor, size: 16.r),
                        SizedBox(width: 8.w),
                        Text(
                          feature,
                          style: AppTextStyle.s12_w400(color: colors.textColor),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
