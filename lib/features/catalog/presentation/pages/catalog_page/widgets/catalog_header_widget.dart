part of '../catalog_page_widgets_imports.dart';

class _CatalogHeaderWidget extends StatelessWidget {
  final String? categoryTitle;
  final SortOption selectedSort;
  final FilterEntity activeFilter;
  final VoidCallback onSortTap;
  final VoidCallback onFilterTap;

  const _CatalogHeaderWidget({
    this.categoryTitle,
    required this.selectedSort,
    required this.activeFilter,
    required this.onSortTap,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final filterCount = activeFilter.activeCount;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: colors.white,
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Sort button
          _ToolButton(
            icon: Icons.sort_rounded,
            label: selectedSort == SortOption.relevant
                ? 'ترتيب'
                : selectedSort.label,
            colors: colors,
            isActive: selectedSort != SortOption.relevant,
            onTap: onSortTap,
          ),
          SizedBox(width: 10.w),
          // Filter button
          _ToolButton(
            icon: Icons.tune_rounded,
            label: filterCount > 0 ? 'فلتر ($filterCount)' : 'فلتر',
            colors: colors,
            isActive: filterCount > 0,
            onTap: onFilterTap,
          ),
          const Spacer(),
          if (categoryTitle != null)
            Text(
              categoryTitle!,
              style: AppTextStyle.s13_w500(color: colors.subTextGreyColor),
            ),
        ],
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final AppColors colors;
  final bool isActive;
  final VoidCallback onTap;

  const _ToolButton({
    required this.icon,
    required this.label,
    required this.colors,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: isActive
              ? colors.primary.withValues(alpha: 0.10)
              : colors.greyWhite.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isActive
                ? colors.primary.withValues(alpha: 0.30)
                : Colors.transparent,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 16.r,
                color: isActive ? colors.primary : colors.subTextGreyColor),
            SizedBox(width: 5.w),
            Text(
              label,
              style: isActive
                  ? AppTextStyle.s12_w500(color: colors.primary)
                  : AppTextStyle.s12_w400(color: colors.subTextGreyColor),
            ),
          ],
        ),
      ),
    );
  }
}
