import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/enums/sort_option.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class SortBottomSheet extends StatelessWidget {
  final SortOption selected;
  final ValueChanged<SortOption> onSelect;

  const SortBottomSheet({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  static Future<void> show(
    BuildContext context, {
    required SortOption selected,
    required ValueChanged<SortOption> onSelect,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => SortBottomSheet(selected: selected, onSelect: onSelect),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: colors.greyWhite,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'ترتيب حسب',
            style: AppTextStyle.s18_w700(color: colors.textColor),
          ),
          SizedBox(height: 12.h),
          ...SortOption.values.map(
            (option) => _SortOptionTile(
              option: option,
              isSelected: selected == option,
              onTap: () {
                onSelect(option);
                Navigator.pop(context);
              },
              colors: colors,
            ),
          ),
        ],
      ),
    );
  }
}

class _SortOptionTile extends StatelessWidget {
  final SortOption option;
  final bool isSelected;
  final VoidCallback onTap;
  final AppColors colors;

  const _SortOptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 4.w),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22.r,
              height: 22.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? colors.primary : colors.disableGray,
                  width: isSelected ? 6 : 2,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              option.label,
              style: isSelected
                  ? AppTextStyle.s14_w700(color: colors.primary)
                  : AppTextStyle.s14_w400(color: colors.textColor),
            ),
          ],
        ),
      ),
    );
  }
}
