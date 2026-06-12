import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class BuyerBottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BuyerBottomNavWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _labels = ['الرئيسية', 'المنتجات', 'طلباتي', 'حسابي'];

  static const _icons = [
    Icons.home_outlined,
    Icons.grid_view_outlined,
    Icons.receipt_long_outlined,
    Icons.person_outline_rounded,
  ];

  static const _activeIcons = [
    Icons.home_rounded,
    Icons.grid_view_rounded,
    Icons.receipt_long_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        color: colors.white,
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60.h,
          child: Row(
            children: List.generate(
              4,
              (i) => Expanded(
                child: _NavItem(
                  icon: _icons[i],
                  activeIcon: _activeIcons[i],
                  label: _labels[i],
                  isActive: currentIndex == i,
                  activeColor: colors.tealColor,
                  inactiveColor: colors.subTextGreyColor,
                  onTap: () => onTap(i),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isActive)
            Container(
              width: 28.r,
              height: 3.r,
              margin: EdgeInsets.only(bottom: 4.h),
              decoration: BoxDecoration(
                color: activeColor,
                borderRadius: BorderRadius.circular(2.r),
              ),
            )
          else
            SizedBox(height: 7.h),
          Icon(
            isActive ? activeIcon : icon,
            color: isActive ? activeColor : inactiveColor,
            size: 22.r,
          ),
          SizedBox(height: 3.h),
          Text(
            label,
            style: AppTextStyle.s10_w400(
              color: isActive ? activeColor : inactiveColor,
            ),
          ),
        ],
      ),
    );
  }
}
