part of 'seller_all_orders_page_widgets_imports.dart';

class OrderListItemWidget extends StatelessWidget {
  const OrderListItemWidget({super.key, required this.order});

  final OrderEntity order;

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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final statusColor = _statusColor(order.status, colors);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: BorderDirectional(
          start: BorderSide(color: statusColor, width: 4.w),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  order.orderNumber,
                  style: AppTextStyle.s14_w700(color: colors.textColor),
                ),
                SizedBox(width: 8.w),
                Text(
                  _formatDate(order.createdAt),
                  style: AppTextStyle.s11_w400(color: colors.subTextGreyColor),
                ),
                const Spacer(),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    _statusLabel(order.status),
                    style: AppTextStyle.s10_w500(color: statusColor),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                CircleAvatar(
                  radius: 15.r,
                  backgroundColor: colors.tealColor,
                  child: Text(
                    order.buyerInitial,
                    style: AppTextStyle.s12_w700(color: Colors.white),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    order.buyerName,
                    style: AppTextStyle.s13_w500(color: colors.textColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${order.totalAmount.toStringAsFixed(0)} ج.م',
                      style: AppTextStyle.s14_w700(color: statusColor),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${order.itemsCount} منتجات',
                      style:
                          AppTextStyle.s11_w400(color: colors.subTextGreyColor),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
