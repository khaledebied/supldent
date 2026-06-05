part of 'order_details_page_widgets_imports.dart';

class OrderItemsSectionWidget extends StatelessWidget {
  const OrderItemsSectionWidget({super.key, required this.items});

  final List<OrderItemEntity> items;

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
                    color: colors.tealColor,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(width: 10.w),
                Text('المنتجات',
                    style: AppTextStyle.s15_w400(color: colors.textColor)),
                SizedBox(width: 8.w),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: colors.tealColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Text('${items.length}',
                      style: AppTextStyle.s11_w500(color: colors.tealColor)),
                ),
              ],
            ),
          ),
          ...items.asMap().entries.map((e) {
            final isLast = e.key == items.length - 1;
            return Column(
              children: [
                if (e.key > 0)
                  Divider(
                      height: 1,
                      indent: 16.w,
                      endIndent: 16.w,
                      color: colors.greyWhite),
                _buildItem(colors, e.value, isLast),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildItem(AppColors colors, OrderItemEntity item, bool isLast) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, isLast ? 16.h : 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Image with quantity badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 58.r,
                height: 58.r,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colors.greyWhite,
                      colors.greyWhite.withValues(alpha: 0.5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(Icons.medication_liquid_outlined,
                    color: colors.disableGray, size: 26.r),
              ),
              Positioned(
                bottom: -4,
                left: -4,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: colors.tealColor,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: colors.white, width: 1.5),
                  ),
                  child: Text(
                    '×${item.quantity}',
                    style: AppTextStyle.s10_w700(color: colors.white),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 14.w),
          // Name + SKU
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: AppTextStyle.s13_w500(color: colors.textColor),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.productSku != null) ...[
                  SizedBox(height: 3.h),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
                    decoration: BoxDecoration(
                      color: colors.greyWhite,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      item.productSku!,
                      style: AppTextStyle.s10_w400(
                          color: colors.subTextGreyColor),
                    ),
                  ),
                ],
                SizedBox(height: 4.h),
                Text(
                  '${item.unitPrice.toStringAsFixed(0)} ج.م × ${item.quantity}',
                  style:
                      AppTextStyle.s11_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          // Line total
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item.lineTotal.toStringAsFixed(0)}',
                style: AppTextStyle.s16_w700(color: colors.tealColor),
              ),
              Text('ج.م',
                  style:
                      AppTextStyle.s10_w400(color: colors.tealColor)),
            ],
          ),
        ],
      ),
    );
  }
}
