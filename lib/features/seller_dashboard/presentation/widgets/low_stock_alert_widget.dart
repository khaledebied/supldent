import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/product_entity.dart';

class LowStockAlertWidget extends StatefulWidget {
  final List<ProductEntity> products;
  final VoidCallback onManageStock;

  const LowStockAlertWidget({
    super.key,
    required this.products,
    required this.onManageStock,
  });

  @override
  State<LowStockAlertWidget> createState() => _LowStockAlertWidgetState();
}

class _LowStockAlertWidgetState extends State<LowStockAlertWidget>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _chevronController;

  @override
  void initState() {
    super.initState();
    _chevronController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  void dispose() {
    _chevronController.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _chevronController.forward() : _chevronController.reverse();
  }

  Color _urgencyColor(int stock) {
    final colors = AppColors.of(context);
    if (stock <= 2) return colors.snackBarRedError;
    if (stock <= 5) return colors.sellerOrange;
    return colors.snackBarYellowAlert;
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    if (widget.products.isEmpty) return const SizedBox.shrink();

    final criticalCount =
        widget.products.where((p) => p.currentStock <= 2).length;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.stockWarnBg,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: colors.stockWarnBorder),
        boxShadow: [
          BoxShadow(
            color: colors.snackBarYellowAlert.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _Header(
            productCount: widget.products.length,
            criticalCount: criticalCount,
            expanded: _expanded,
            chevronController: _chevronController,
            onToggle: _toggle,
            colors: colors,
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: _ExpandedBody(
              products: widget.products,
              urgencyColor: _urgencyColor,
              colors: colors,
            ),
            crossFadeState: _expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
          _ActionButton(onTap: widget.onManageStock),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.productCount,
    required this.criticalCount,
    required this.expanded,
    required this.chevronController,
    required this.onToggle,
    required this.colors,
  });

  final int productCount;
  final int criticalCount;
  final bool expanded;
  final AnimationController chevronController;
  final VoidCallback onToggle;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 10.h),
        child: Row(
          children: [
            RotationTransition(
              turns: Tween(begin: 0.0, end: 0.5).animate(
                CurvedAnimation(
                    parent: chevronController, curve: Curves.easeInOut),
              ),
              child: Container(
                width: 28.r,
                height: 28.r,
                decoration: BoxDecoration(
                  color: colors.snackBarYellowAlert.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.keyboard_arrow_down_rounded,
                    color: colors.sellerDeepOrange, size: 20.r),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.inventory_2_outlined,
                          color: colors.sellerDeepOrange, size: 15.r),
                      SizedBox(width: 4.w),
                      Text(
                        'تنبيه المخزون',
                        style: AppTextStyle.s13_w500(
                            color: colors.sellerDeepOrange),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '$productCount منتجات على وشك النفاد',
                    style: AppTextStyle.s12_w400(
                        color: colors.sellerDeepOrange),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _CountBadge(
                  icon: Icons.warning_amber_rounded,
                  count: productCount,
                  color: colors.snackBarYellowAlert,
                ),
                if (criticalCount > 0) ...[
                  SizedBox(width: 6.w),
                  _CountBadge(
                    icon: Icons.error_outline_rounded,
                    count: criticalCount,
                    color: colors.snackBarRedError,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({
    required this.icon,
    required this.count,
    required this.color,
  });

  final IconData icon;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 12.r),
          SizedBox(width: 3.w),
          Text(
            '$count',
            style: AppTextStyle.s11_w500(color: color),
          ),
        ],
      ),
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({
    required this.products,
    required this.urgencyColor,
    required this.colors,
  });

  final List<ProductEntity> products;
  final Color Function(int) urgencyColor;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(height: 1, color: colors.stockWarnBorder),
        SizedBox(height: 4.h),
        ...products.map((product) {
          final color = urgencyColor(product.currentStock);
          final progress =
              (product.currentStock / product.minStock.clamp(1, 9999))
                  .clamp(0.0, 1.0);

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
            child: Row(
              children: [
                Container(
                  width: 6.w,
                  height: 36.h,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style:
                            AppTextStyle.s13_w500(color: colors.textColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(3.r),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 4.h,
                          backgroundColor: color.withValues(alpha: 0.15),
                          valueColor: AlwaysStoppedAnimation<Color>(color),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10.w),
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: color.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    '${product.currentStock}/${product.minStock}',
                    style: AppTextStyle.s11_w500(color: color),
                  ),
                ),
              ],
            ),
          );
        }),
        SizedBox(height: 6.h),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 14.h),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 11.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colors.sellerAmberGradientStart,
                colors.sellerAmberGradientEnd,
              ],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: colors.sellerDeepOrange.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.tune_rounded, color: Colors.white, size: 16.r),
              SizedBox(width: 6.w),
              const Text(
                'إدارة المخزون',
                style: AppTextStyle.s13_w500(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
