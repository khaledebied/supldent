part of 'order_details_page_widgets_imports.dart';

class OrderPricingSectionWidget extends StatelessWidget {
  const OrderPricingSectionWidget({
    super.key,
    required this.order,
    required this.statusColor,
  });

  final OrderEntity order;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 14.h),
            child: Row(
              children: [
                Container(
                  width: 4.w,
                  height: 18.h,
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(width: 10.w),
                Text('ملخص الفاتورة',
                    style: AppTextStyle.s15_w400(color: colors.textColor)),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                _pricingRow(colors, 'المجموع الفرعي',
                    '${order.subtotal.toStringAsFixed(0)} ج.م'),
                if (order.deliveryFee > 0) ...[
                  SizedBox(height: 12.h),
                  _pricingRow(
                    colors,
                    'رسوم التوصيل',
                    '+${order.deliveryFee.toStringAsFixed(0)} ج.م',
                    icon: Icons.local_shipping_outlined,
                  ),
                ],
                if (order.discount > 0) ...[
                  SizedBox(height: 12.h),
                  _pricingRow(
                    colors,
                    'خصم',
                    '- ${order.discount.toStringAsFixed(0)} ج.م',
                    valueColor: colors.snackBarGreenSuccess,
                    icon: Icons.discount_outlined,
                    iconColor: colors.snackBarGreenSuccess,
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 16.h),
          // Dashed divider
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CustomPaint(
              size: Size(double.infinity, 1),
              painter: _DashedLinePainter(color: colors.greyWhite),
            ),
          ),
          SizedBox(height: 14.h),
          // Total highlighted row
          Container(
            margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
            padding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  statusColor.withValues(alpha: 0.1),
                  statusColor.withValues(alpha: 0.04),
                ],
              ),
              borderRadius: BorderRadius.circular(14.r),
              border:
                  Border.all(color: statusColor.withValues(alpha: 0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('الإجمالي',
                        style: AppTextStyle.s12_w400(
                            color: colors.subTextGreyColor)),
                    SizedBox(height: 2.h),
                    Text('شامل الضريبة والتوصيل',
                        style: AppTextStyle.s10_w400(
                            color: colors.disableGray)),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      order.totalAmount.toStringAsFixed(0),
                      style: AppTextStyle.s24_w700(color: statusColor),
                    ),
                    SizedBox(width: 4.w),
                    Text('ج.م',
                        style: AppTextStyle.s14_w500(color: statusColor)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pricingRow(
    AppColors colors,
    String label,
    String value, {
    Color? valueColor,
    IconData? icon,
    Color? iconColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14.r, color: iconColor ?? colors.subTextGreyColor),
              SizedBox(width: 6.w),
            ],
            Text(label,
                style: AppTextStyle.s13_w400(color: colors.subTextGreyColor)),
          ],
        ),
        Text(
          value,
          style: AppTextStyle.s13_w500(
              color: valueColor ?? colors.textColor),
        ),
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    const dashWidth = 8.0;
    const dashSpace = 5.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashWidth, 0), paint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter old) => old.color != color;
}
