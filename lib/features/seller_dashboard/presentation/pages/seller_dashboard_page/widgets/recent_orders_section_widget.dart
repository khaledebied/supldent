part of 'seller_dashboard_page_widgets_imports.dart';

class RecentOrdersSectionWidget extends StatelessWidget {
  const RecentOrdersSectionWidget({
    super.key,
    required this.orders,
    required this.onViewAll,
  });

  final List<OrderEntity> orders;
  final VoidCallback onViewAll;

  Color _statusColor(OrderStatus status, AppColors colors) {
    switch (status) {
      case OrderStatus.newOrder:
        return colors.orderStatusNew;
      case OrderStatus.confirmed:
        return colors.orderStatusConfirmed;
      case OrderStatus.processing:
        return colors.orderStatusProcessing;
      case OrderStatus.shipped:
        return colors.orderStatusShipped;
      case OrderStatus.delivered:
        return colors.orderStatusDelivered;
      case OrderStatus.cancelled:
        return colors.orderStatusCancelled;
    }
  }

  String _statusLabel(OrderStatus status) {
    switch (status) {
      case OrderStatus.newOrder:
        return 'جديد';
      case OrderStatus.confirmed:
        return 'مؤكد';
      case OrderStatus.processing:
        return 'جاري';
      case OrderStatus.shipped:
        return 'مشحون';
      case OrderStatus.delivered:
        return 'مسلّم';
      case OrderStatus.cancelled:
        return 'ملغي';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final recent = orders.take(5).toList();

    if (recent.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SectionHeaderWidget(title: 'آخر الطلبات', onViewAll: onViewAll),
        SizedBox(height: 12.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: colors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: recent.asMap().entries.map((entry) {
              final idx = entry.key;
              final order = entry.value;
              final statusColor = _statusColor(order.status, colors);
              return Column(
                children: [
                  GestureDetector(
                    onTap: () => context.router
                        .push(OrderDetailsRoute(orderId: order.id)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 12.h),
                      child: Row(
                        children: [
                          Icon(Icons.chevron_left_rounded,
                              color: colors.subTextGreyColor, size: 20.r),
                          const Spacer(),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 3.h),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              _statusLabel(order.status),
                              style: AppTextStyle.s10_w500(color: statusColor),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '${order.totalAmount.toStringAsFixed(0)} ج.م',
                            style: AppTextStyle.s13_w500(color: colors.textColor),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            order.orderNumber,
                            style: AppTextStyle.s14_w700(color: colors.textColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (idx < recent.length - 1)
                    Divider(
                      height: 1,
                      indent: 16.w,
                      endIndent: 16.w,
                      color: colors.disableGray.withValues(alpha: 0.5),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
