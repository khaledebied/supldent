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

    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: isOtherSelected ? 0.5 : 1.0,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          scale: isSelected ? 1.02 : 1.0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: colors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: isSelected
                    ? activeColor
                    : colors.disableGray.withValues(alpha: 0.4),
                width: isSelected ? 2.0 : 1.0,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: activeColor.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                      BoxShadow(
                        color: activeColor.withValues(alpha: 0.08),
                        blurRadius: 40,
                        offset: const Offset(0, 14),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: colors.black.withValues(alpha: 0.04),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header row: icon + title/subtitle + checkmark badge
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 52.r,
                      height: 52.r,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            activeColor,
                            activeColor.withValues(alpha: 0.65),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: Icon(icon, color: Colors.white, size: 24.r),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style:
                                AppTextStyle.s16_w700(color: colors.textColor),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            subtitle,
                            style: AppTextStyle.s12_w400(
                                color: colors.subTextGreyColor),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // Checkmark badge — no Stack needed
                    AnimatedScale(
                      scale: isSelected ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.elasticOut,
                      child: Container(
                        width: 24.r,
                        height: 24.r,
                        decoration: BoxDecoration(
                          color: activeColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check, color: Colors.white, size: 14.r),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: colors.disableGray.withValues(alpha: 0.35),
                ),
                SizedBox(height: 12.h),
                // Feature list
                ...features.map(
                  (feature) => Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Row(
                      children: [
                        Container(
                          width: 20.r,
                          height: 20.r,
                          decoration: BoxDecoration(
                            color: activeColor.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: activeColor,
                            size: 12.r,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Flexible(
                          child: Text(
                            feature,
                            style: AppTextStyle.s13_w400(color: colors.textColor),
                          ),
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
