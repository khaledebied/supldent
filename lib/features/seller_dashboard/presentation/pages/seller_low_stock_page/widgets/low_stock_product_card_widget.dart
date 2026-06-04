part of 'seller_low_stock_widgets_imports.dart';

class LowStockProductCardWidget extends StatelessWidget {
  const LowStockProductCardWidget({super.key, required this.product});

  final ProductEntity product;

  Color _urgencyColor(int stock, AppColors colors) {
    if (stock <= 2) return colors.snackBarRedError;
    if (stock <= 5) return colors.sellerOrange;
    return colors.snackBarYellowAlert;
  }

  String _urgencyLabel(int stock) {
    if (stock <= 2) return 'حرج';
    if (stock <= 5) return 'منخفض';
    return 'تحذير';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final urgencyColor = _urgencyColor(product.currentStock, colors);
    final progress = product.currentStock / product.minStock.clamp(1, 999);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: BorderDirectional(
          start: BorderSide(color: urgencyColor, width: 4.w),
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
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: urgencyColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: urgencyColor,
                    size: 22.r,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    product.name,
                    style: AppTextStyle.s14_w700(color: colors.textColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: urgencyColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    _urgencyLabel(product.currentStock),
                    style: AppTextStyle.s10_w500(color: urgencyColor),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Text(
                  'المتبقي: ',
                  style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
                ),
                Text(
                  '${product.currentStock}',
                  style: AppTextStyle.s14_w700(color: urgencyColor),
                ),
                Text(
                  ' / الحد الأدنى: ${product.minStock}',
                  style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.r),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 6.h,
                backgroundColor: urgencyColor.withValues(alpha: 0.15),
                valueColor: AlwaysStoppedAnimation<Color>(urgencyColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
