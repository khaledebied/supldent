part of 'seller_dashboard_page_widgets_imports.dart';

class KpiGridWidget extends StatelessWidget {
  const KpiGridWidget({super.key, required this.entity});

  final SellerDashboardEntity entity;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 8.h,
        childAspectRatio: 1.5,
        children: [
          KpiCardWidget(
            bgColor: colors.tealColor,
            label: 'إيراداتك اليوم',
            value: '${entity.todayRevenue.toStringAsFixed(0)} ج.م',
            trendText: '+${entity.todayRevenueChange.toStringAsFixed(0)}%',
            trendUp: entity.todayRevenueChange >= 0,
            subLabel: 'مقارنةً بالأمس',
          ),
          KpiCardWidget(
            bgColor: colors.sellerOrange,
            label: 'طلبات جديدة',
            value: '${entity.pendingOrdersCount}',
            subLabel: 'تحتاج تأكيد',
            isPulsing: entity.pendingOrdersCount > 0,
          ),
          KpiCardWidget(
            bgColor: colors.sellerNavy,
            label: 'إجمالي المنتجات',
            value: '${entity.totalProducts}',
            subLabel: '${entity.draftProducts} مسودات',
          ),
          KpiCardWidget(
            bgColor: colors.greyWhite,
            label: 'تقييم المتجر',
            value: '${entity.storeRating}',
            subLabel: 'من ${entity.ratingCount} تقييم',
            textColor: colors.textColor,
          ),
        ],
      ),
    );
  }
}
