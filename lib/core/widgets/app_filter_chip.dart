import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

/// A single animated filter chip. Used standalone or inside [AppFilterChipList].
class AppFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color activeColor;
  final VoidCallback onTap;

  const AppFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected
                ? activeColor
                : colors.disableGray.withValues(alpha: 0.4),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.2),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: AppTextStyle.s12_w500(
            color: isSelected ? Colors.white : colors.subTextGreyColor,
          ),
        ),
      ),
    );
  }
}

/// A horizontally scrollable row of [AppFilterChip]s.
///
/// Generic over [T] — pass any type as the selection value.
/// ```dart
/// AppFilterChipList<OrderStatus?>(
///   items: [(null, 'الكل'), (OrderStatus.newOrder, 'جديد'), ...],
///   selected: currentFilter,
///   onSelected: (v) => cubit.onUpdateData(v),
///   activeColor: colors.primary,
/// )
/// ```
class AppFilterChipList<T> extends StatelessWidget {
  /// Each entry is (value, displayLabel).
  final List<(T, String)> items;
  final T selected;
  final void Function(T value) onSelected;
  final Color? activeColor;
  final double height;
  final EdgeInsets? padding;

  const AppFilterChipList({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
    this.activeColor,
    this.height = 36,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final chipColor = activeColor ?? colors.primary;

    return SizedBox(
      height: height.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding ?? EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (_, i) {
          final (value, label) = items[i];
          return AppFilterChip(
            label: label,
            isSelected: selected == value,
            activeColor: chipColor,
            onTap: () => onSelected(value),
          );
        },
      ),
    );
  }
}
