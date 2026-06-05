part of 'order_details_page_widgets_imports.dart';

class OrderBuyerCardWidget extends StatelessWidget {
  const OrderBuyerCardWidget({super.key, required this.order});

  final OrderEntity order;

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
        children: [
          // ── Buyer header ──────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                // Gradient avatar
                Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colors.tealColor, colors.tealColor.withValues(alpha: 0.6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colors.tealColor.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      order.buyerInitial,
                      style: AppTextStyle.s18_w700(color: colors.white),
                    ),
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.buyerName,
                          style:
                              AppTextStyle.s15_w400(color: colors.textColor)),
                      if (order.buyerPhone != null) ...[
                        SizedBox(height: 3.h),
                        Row(
                          children: [
                            Icon(Icons.phone_outlined,
                                size: 12.r, color: colors.subTextGreyColor),
                            SizedBox(width: 4.w),
                            Text(order.buyerPhone!,
                                style: AppTextStyle.s12_w400(
                                    color: colors.subTextGreyColor)),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Contact action buttons ─────────────────────────────────────
          if (order.buyerPhone != null) ...[
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
              child: Row(
                children: [
                  Expanded(
                    child: _contactButton(
                      colors,
                      icon: Icons.phone_rounded,
                      label: 'اتصال',
                      color: colors.snackBarGreenSuccess,
                      onTap: () => _callPhone(order.buyerPhone!),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: _contactButton(
                      colors,
                      icon: Icons.copy_rounded,
                      label: 'نسخ الرقم',
                      color: colors.subTextGreyColor,
                      onTap: () {
                        Clipboard.setData(
                            ClipboardData(text: order.buyerPhone!));
                        AppSnackBar.showSuccessSnackBar('تم نسخ رقم الهاتف');
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],

          // ── Address ────────────────────────────────────────────────────
          if (order.buyerAddress != null) ...[
            _divider(colors),
            GestureDetector(
              onTap: () => _openMaps(order.buyerAddress!),
              child: Container(
                margin: EdgeInsets.all(16.r),
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      colors.sellerOrange.withValues(alpha: 0.08),
                      colors.sellerOrange.withValues(alpha: 0.03),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                      color: colors.sellerOrange.withValues(alpha: 0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: colors.sellerOrange.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.location_on_rounded,
                          color: colors.sellerOrange, size: 18.r),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('عنوان التوصيل',
                              style: AppTextStyle.s11_w500(
                                  color: colors.sellerOrange)),
                          SizedBox(height: 4.h),
                          Text(
                            order.buyerAddress!,
                            style:
                                AppTextStyle.s13_w400(color: colors.textColor),
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              Icon(Icons.open_in_new,
                                  size: 12.r, color: colors.sellerOrange),
                              SizedBox(width: 4.w),
                              Text(
                                'افتح في خرائط Google',
                                style: AppTextStyle.s11_w500(
                                    color: colors.sellerOrange),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          // ── Payment + notes ────────────────────────────────────────────
          if (order.paymentMethod != null) ...[
            _divider(colors),
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: colors.tealColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(Icons.payment_rounded,
                        color: colors.tealColor, size: 18.r),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('طريقة الدفع',
                          style: AppTextStyle.s11_w400(
                              color: colors.subTextGreyColor)),
                      SizedBox(height: 2.h),
                      Text(order.paymentMethod!,
                          style:
                              AppTextStyle.s13_w500(color: colors.textColor)),
                    ],
                  ),
                ],
              ),
            ),
          ],

          if (order.deliveryNotes != null &&
              order.deliveryNotes!.isNotEmpty) ...[
            _divider(colors),
            Padding(
              padding: EdgeInsets.all(16.r),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: colors.snackBarYellowAlert.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(Icons.sticky_note_2_outlined,
                        color: colors.snackBarYellowAlert, size: 18.r),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ملاحظات التوصيل',
                            style: AppTextStyle.s11_w400(
                                color: colors.subTextGreyColor)),
                        SizedBox(height: 2.h),
                        Text(order.deliveryNotes!,
                            style: AppTextStyle.s13_w400(
                                color: colors.textColor)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _contactButton(
    AppColors colors, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16.r),
            SizedBox(width: 6.w),
            Text(label, style: AppTextStyle.s12_w500(color: color)),
          ],
        ),
      ),
    );
  }

  Widget _divider(AppColors colors) =>
      Divider(height: 1, thickness: 1, color: colors.greyWhite);

  Future<void> _openMaps(String address) async {
    final encoded = Uri.encodeComponent(address);
    final uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$encoded');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      AppSnackBar.showWarningSnackBar(message: 'تعذّر فتح الخريطة');
    }
  }

  Future<void> _callPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      Clipboard.setData(ClipboardData(text: phone));
      AppSnackBar.showSuccessSnackBar('تم نسخ رقم الهاتف');
    }
  }
}
