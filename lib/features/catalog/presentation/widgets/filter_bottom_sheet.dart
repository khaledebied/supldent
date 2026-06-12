import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/filter_entity.dart';

class FilterBottomSheet extends StatefulWidget {
  final FilterEntity initialFilter;
  final ValueChanged<FilterEntity> onApply;

  const FilterBottomSheet({
    super.key,
    required this.initialFilter,
    required this.onApply,
  });

  static Future<void> show(
    BuildContext context, {
    required FilterEntity initialFilter,
    required ValueChanged<FilterEntity> onApply,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (_) => FilterBottomSheet(
        initialFilter: initialFilter,
        onApply: onApply,
      ),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late FilterEntity _filter;
  late RangeValues _priceRange;

  static const _availableBrands = [
    'Oral-B', 'Colgate', '3M Filtek', 'Heraeus', 'Dentsply'
  ];

  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
    _priceRange =
        RangeValues(_filter.priceMin, _filter.priceMax.clamp(0, 5000));
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final bottomPad = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h + bottomPad),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHandle(colors),
          SizedBox(height: 4.h),
          _buildTitleRow(colors),
          SizedBox(height: 20.h),
          _buildPriceSection(colors),
          SizedBox(height: 20.h),
          _buildRatingSection(colors),
          SizedBox(height: 20.h),
          _buildBrandsSection(colors),
          SizedBox(height: 20.h),
          _buildToggles(colors),
          SizedBox(height: 24.h),
          _buildActions(colors),
        ],
      ),
    );
  }

  Widget _buildHandle(AppColors colors) {
    return Center(
      child: Container(
        width: 40.w,
        height: 4.h,
        decoration: BoxDecoration(
          color: colors.greyWhite,
          borderRadius: BorderRadius.circular(2.r),
        ),
      ),
    );
  }

  Widget _buildTitleRow(AppColors colors) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('تصفية النتائج',
            style: AppTextStyle.s18_w700(color: colors.textColor)),
        if (_filter.hasFilters)
          GestureDetector(
            onTap: () => setState(() {
              _filter = FilterEntity.empty;
              _priceRange = const RangeValues(0, 5000);
            }),
            child: Text('مسح الكل',
                style: AppTextStyle.s13_w500(color: colors.dangerColor)),
          ),
      ],
    );
  }

  Widget _buildPriceSection(AppColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('نطاق السعر',
                style: AppTextStyle.s14_w700(color: colors.textColor)),
            Text(
              '${_priceRange.start.toInt()} – ${_priceRange.end.toInt()} ج.م',
              style: AppTextStyle.s13_w500(color: colors.primary),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: colors.primary,
            inactiveTrackColor: colors.greyWhite,
            thumbColor: colors.primary,
            overlayColor: colors.primary.withValues(alpha: 0.15),
            rangeThumbShape:
                const RoundRangeSliderThumbShape(enabledThumbRadius: 8),
          ),
          child: RangeSlider(
            min: 0,
            max: 5000,
            divisions: 100,
            values: _priceRange,
            onChanged: (values) => setState(() {
              _priceRange = values;
              _filter = _filter.copyWith(
                priceMin: values.start,
                priceMax: values.end,
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingSection(AppColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('الحد الأدنى للتقييم',
            style: AppTextStyle.s14_w700(color: colors.textColor)),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(5, (index) {
            final rating = index + 1;
            final isSelected = _filter.minRating == rating;
            return GestureDetector(
              onTap: () => setState(() {
                _filter = _filter.copyWith(
                    minRating: () => isSelected ? null : rating);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                    horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? colors.primary
                      : colors.primary.withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected
                        ? colors.primary
                        : colors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star_rounded,
                        size: 14.r,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFFFFB300)),
                    SizedBox(width: 2.w),
                    Text(
                      '$rating+',
                      style: AppTextStyle.s12_w500(
                          color: isSelected
                              ? Colors.white
                              : colors.textColor),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildBrandsSection(AppColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('العلامة التجارية',
            style: AppTextStyle.s14_w700(color: colors.textColor)),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: _availableBrands.map((brand) {
            final isSelected = _filter.brands.contains(brand);
            return GestureDetector(
              onTap: () => setState(() {
                final brands = List<String>.from(_filter.brands);
                if (isSelected) {
                  brands.remove(brand);
                } else {
                  brands.add(brand);
                }
                _filter = _filter.copyWith(brands: brands);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                    horizontal: 14.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? colors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected
                        ? colors.primary
                        : colors.disableGray,
                  ),
                ),
                child: Text(
                  brand,
                  style: AppTextStyle.s12_w500(
                    color: isSelected ? Colors.white : colors.textColor,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildToggles(AppColors colors) {
    return Column(
      children: [
        _ToggleTile(
          label: 'متاح في المخزن فقط',
          icon: Icons.inventory_2_rounded,
          value: _filter.inStockOnly,
          colors: colors,
          onChanged: (v) => setState(
              () => _filter = _filter.copyWith(inStockOnly: v)),
        ),
        SizedBox(height: 8.h),
        _ToggleTile(
          label: 'بائعون موثقون فقط',
          icon: Icons.verified_rounded,
          value: _filter.verifiedSellersOnly,
          colors: colors,
          onChanged: (v) => setState(
              () => _filter = _filter.copyWith(verifiedSellersOnly: v)),
        ),
      ],
    );
  }

  Widget _buildActions(AppColors colors) {
    return Row(
      children: [
        Expanded(
          child: AppTextButton.maxCustom(
            text: 'إلغاء',
            bgColor: colors.greyWhite,
            txtColor: colors.textColor,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30.r),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: AppTextButton.maxCustom(
              text: 'تطبيق الفلاتر',
              bgColor: colors.primary,
              txtColor: Colors.white,
              onPressed: () {
                widget.onApply(_filter);
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool value;
  final AppColors colors;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.label,
    required this.icon,
    required this.value,
    required this.colors,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: value
              ? colors.primary.withValues(alpha: 0.06)
              : colors.greyWhite.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: value
                ? colors.primary.withValues(alpha: 0.25)
                : colors.greyWhite,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 18.r,
                color: value ? colors.primary : colors.subTextGreyColor),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(label,
                  style: AppTextStyle.s13_w500(
                      color: value ? colors.primary : colors.textColor)),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: value ? colors.primary : colors.disableGray,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment:
                    value ? Alignment.centerRight : Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.all(3.r),
                  child: Container(
                    width: 18.r,
                    height: 18.r,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
