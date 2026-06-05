import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';


class PendingOrderCardWidget extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback onConfirm;

  const PendingOrderCardWidget({
    super.key,
    required this.order,
    required this.onConfirm,
  });

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: () => context.router.push(OrderDetailsRoute(orderId: order.id)),
      child: Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(12.r),
        // BorderDirectional: start = RIGHT in RTL ✓
        border: BorderDirectional(
          start: BorderSide(color: colors.sellerOrange, width: 4.w),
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
          // start = RIGHT in RTL ✓
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: order number (RIGHT) | date | "جديد" badge (LEFT)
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
                    color: colors.sellerOrange.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    'جديد',
                    style: AppTextStyle.s10_w500(color: colors.sellerOrange),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            // Row 2: avatar (RIGHT) | buyer name
            Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundColor: colors.tealColor,
                  child: Text(
                    order.buyerInitial,
                    style: AppTextStyle.s12_w700(color: Colors.white),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  order.buyerName,
                  style: AppTextStyle.s13_w500(color: colors.textColor),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            // Row 3: amount info (RIGHT) | confirm button (LEFT)
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${order.totalAmount.toStringAsFixed(0)} ج.م',
                      style: AppTextStyle.s14_w700(color: colors.sellerOrange),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${order.itemsCount} منتجات',
                      style: AppTextStyle.s11_w400(
                          color: colors.subTextGreyColor),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.sellerOrange,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 8.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'تأكيد الطلب',
                    style: AppTextStyle.s13_w500(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    );
  }
}
