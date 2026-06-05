import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/product_entity.dart';
import 'package:auto_route/auto_route.dart';

class InventoryDashboardSectionWidget extends StatelessWidget {
  final int totalProducts;
  final List<ProductEntity> lowStockProducts;

  const InventoryDashboardSectionWidget({
    super.key,
    required this.totalProducts,
    required this.lowStockProducts,
  });

  int get _outOfStockCount =>
      lowStockProducts.where((p) => p.currentStock == 0).length;

  int get _lowStockCount =>
      lowStockProducts.where((p) => p.currentStock > 0).length;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: colors.sellerOrange.withValues(alpha: 0.12),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(colors),
            _buildStatsRow(colors),
            if (lowStockProducts.isNotEmpty) ...[
              _buildDivider(colors),
              _buildAlertSection(colors),
            ],
            _buildFooterButton(context, colors),
          ],
        ),
      ),
    );
  }

  // ── Header ──────────────────────────────────────────────────────────────

  Widget _buildHeader(AppColors colors) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 16.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.sellerOrange,
            colors.sellerOrangeDark,
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.inventory_2_rounded,
              color: Colors.white,
              size: 22.r,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'إدارة المخزون',
                  style: AppTextStyle.s16_w700(color: Colors.white),
                ),
                SizedBox(height: 2.h),
                Text(
                  'نظرة عامة على مخزون منتجاتك',
                  style: AppTextStyle.s11_w400(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          if (lowStockProducts.isNotEmpty)
            _PulsingBadge(count: lowStockProducts.length),
        ],
      ),
    );
  }

  // ── Stats row ────────────────────────────────────────────────────────────

  Widget _buildStatsRow(AppColors colors) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              icon: Icons.layers_rounded,
              label: 'إجمالي المنتجات',
              value: '$totalProducts',
              color: colors.tealColor,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: _StatCard(
              icon: Icons.warning_amber_rounded,
              label: 'مخزون منخفض',
              value: '$_lowStockCount',
              color: colors.sellerAmberGradientStart,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: _StatCard(
              icon: Icons.remove_shopping_cart_outlined,
              label: 'نفذت الكمية',
              value: '$_outOfStockCount',
              color: colors.snackBarRedError,
            ),
          ),
        ],
      ),
    );
  }

  // ── Divider ──────────────────────────────────────────────────────────────

  Widget _buildDivider(AppColors colors) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: colors.disableGray.withValues(alpha: 0.3),
              height: 1,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Text(
              'تنبيهات المخزون',
              style: AppTextStyle.s11_w500(color: colors.subTextGreyColor),
            ),
          ),
          Expanded(
            child: Divider(
              color: colors.disableGray.withValues(alpha: 0.3),
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  // ── Alert product list ───────────────────────────────────────────────────

  Widget _buildAlertSection(AppColors colors) {
    final visible = lowStockProducts.take(3).toList();
    final remaining = lowStockProducts.length - visible.length;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
      child: Column(
        children: [
          ...visible.map((p) => _LowStockRow(product: p, colors: colors)),
          if (remaining > 0)
            Padding(
              padding: EdgeInsets.only(top: 6.h),
              child: Text(
                '+ $remaining منتج آخر',
                style: AppTextStyle.s11_w500(color: colors.subTextGreyColor),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }

  // ── Footer button ────────────────────────────────────────────────────────

  Widget _buildFooterButton(BuildContext context, AppColors colors) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
      child: GestureDetector(
        onTap: () => context.router.push(const SellerInventoryRoute()),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 13.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colors.sellerAmberGradientStart,
                colors.sellerAmberGradientEnd,
              ],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: colors.sellerDeepOrange.withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.tune_rounded, color: Colors.white, size: 18.r),
              SizedBox(width: 8.w),
              const Text(
                'إدارة المخزون الكامل',
                style: AppTextStyle.s14_w700(color: Colors.white),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white.withValues(alpha: 0.8),
                size: 14.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sub-widgets ──────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.withValues(alpha: 0.18)),
      ),
      child: Column(
        children: [
          Container(
            width: 32.r,
            height: 32.r,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 17.r),
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: AppTextStyle.s18_w700(color: color),
          ),
          SizedBox(height: 3.h),
          Text(
            label,
            style: AppTextStyle.s9_w400(color: color),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _LowStockRow extends StatelessWidget {
  final ProductEntity product;
  final AppColors colors;

  const _LowStockRow({required this.product, required this.colors});

  Color _urgencyColor() {
    if (product.currentStock == 0) return colors.snackBarRedError;
    if (product.currentStock <= 3) return colors.snackBarRedError;
    if (product.currentStock <= 6) return colors.sellerOrange;
    return colors.snackBarYellowAlert;
  }

  String _urgencyLabel() {
    if (product.currentStock == 0) return 'نفد';
    if (product.currentStock <= 3) return 'حرج';
    if (product.currentStock <= 6) return 'منخفض';
    return 'تحذير';
  }

  @override
  Widget build(BuildContext context) {
    final color = _urgencyColor();
    final progress =
        (product.currentStock / product.minStock.clamp(1, 9999)).clamp(0.0, 1.0);

    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Container(
            width: 5.w,
            height: 40.h,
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
                  style: AppTextStyle.s12_w700(color: colors.textColor),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4.r),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5.h,
                    backgroundColor: color.withValues(alpha: 0.12),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                  border:
                      Border.all(color: color.withValues(alpha: 0.3)),
                ),
                child: Text(
                  _urgencyLabel(),
                  style: AppTextStyle.s10_w500(color: color),
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                '${product.currentStock}/${product.minStock}',
                style:
                    AppTextStyle.s10_w400(color: colors.subTextGreyColor),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PulsingBadge extends StatefulWidget {
  final int count;

  const _PulsingBadge({required this.count});

  @override
  State<_PulsingBadge> createState() => _PulsingBadgeState();
}

class _PulsingBadgeState extends State<_PulsingBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _scale = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
              color: Colors.white.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber_rounded,
                color: Colors.white, size: 13.r),
            SizedBox(width: 4.w),
            Text(
              '${widget.count}',
              style: const AppTextStyle.s12_w700(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
