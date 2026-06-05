import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

/// Colored stock availability badge.
/// Green (≥ threshold), amber (< threshold but > 0), red (0).
class StockBadgeWidget extends StatelessWidget {
  final int stockQty;
  final int lowThreshold;

  const StockBadgeWidget({
    super.key,
    required this.stockQty,
    this.lowThreshold = 10,
  });

  Color _color(AppColors colors) {
    if (stockQty == 0) return colors.dangerColor;
    if (stockQty < lowThreshold) return colors.snackBarYellowAlert;
    return colors.snackBarGreenSuccess;
  }

  String _label() {
    if (stockQty == 0) return 'نفذ';
    if (stockQty < lowThreshold) return 'محدود';
    return 'متاح';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final color = _color(colors);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        _label(),
        style: AppTextStyle.s10_w500(color: color),
      ),
    );
  }
}
