import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/filter_entity.dart';

class AppliedFiltersChipsWidget extends StatelessWidget {
  final FilterEntity filter;
  final VoidCallback onClearAll;
  final VoidCallback? onTapChip;

  const AppliedFiltersChipsWidget({
    super.key,
    required this.filter,
    required this.onClearAll,
    this.onTapChip,
  });

  @override
  Widget build(BuildContext context) {
    if (!filter.hasFilters) return const SizedBox.shrink();
    final colors = AppColors.of(context);
    final chips = _buildChipLabels();

    return SizedBox(
      height: 36.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          ...chips.map(
            (label) => Padding(
              padding: EdgeInsets.only(left: 8.w),
              child: GestureDetector(
                onTap: onTapChip,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                        color: colors.primary.withValues(alpha: 0.30)),
                  ),
                  child: Text(
                    label,
                    style: AppTextStyle.s11_w500(color: colors.primary),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 8.w),
            child: GestureDetector(
              onTap: onClearAll,
              child: Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colors.dangerColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                      color: colors.dangerColor.withValues(alpha: 0.25)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.close_rounded,
                        size: 12.r, color: colors.dangerColor),
                    SizedBox(width: 4.w),
                    Text('مسح الكل',
                        style: AppTextStyle.s11_w500(color: colors.dangerColor)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _buildChipLabels() {
    final labels = <String>[];
    if (filter.priceMin > 0 || filter.priceMax < 10000) {
      labels.add('${filter.priceMin.toInt()}–${filter.priceMax.toInt()} ج.م');
    }
    if (filter.minRating != null) {
      labels.add('★ ${filter.minRating!}+');
    }
    if (filter.brands.isNotEmpty) {
      labels.add('العلامات (${filter.brands.length})');
    }
    if (filter.inStockOnly) labels.add('متاح في المخزن');
    if (filter.verifiedSellersOnly) labels.add('بائع موثق');
    return labels;
  }
}
