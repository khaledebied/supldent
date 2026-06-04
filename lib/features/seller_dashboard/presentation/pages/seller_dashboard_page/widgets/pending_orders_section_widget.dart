part of 'seller_dashboard_page_widgets_imports.dart';

class PendingOrdersSectionWidget extends StatelessWidget {
  const PendingOrdersSectionWidget({
    super.key,
    required this.entity,
    required this.bloc,
    required this.onViewAll
  });

  final SellerDashboardEntity entity;
  final SellerDashboardBloc bloc;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      children: [
        SectionHeaderWidget(
          title: 'طلبات تحتاج تأكيد',
          onViewAll: entity.pendingOrders.isNotEmpty ? onViewAll : null,
        ),
        SizedBox(height: 12.h),
        if (entity.pendingOrders.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_rounded,
                    color: colors.green, size: 20.r),
                SizedBox(width: 8.w),
                Text(
                  'كل الطلبات محدثة ✓',
                  style: AppTextStyle.s14_w500(color: colors.green),
                ),
              ],
            ),
          )
        else
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: entity.pendingOrders.take(3).map((order) {
                return PendingOrderCardWidget(
                  order: order,
                  onConfirm: () => bloc.confirmOrder(order.id),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
