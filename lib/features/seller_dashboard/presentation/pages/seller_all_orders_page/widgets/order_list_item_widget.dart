part of 'seller_all_orders_page_widgets_imports.dart';

class OrderListItemWidget extends StatelessWidget {
  const OrderListItemWidget({
    super.key,
    required this.order,
    this.onPrimaryAction,
    this.onReject,
  });

  final OrderEntity order;
  final Future<void> Function()? onPrimaryAction;
  final Future<void> Function(String reason)? onReject;

  @override
  Widget build(BuildContext context) {
    return AppOrderCard(
      order: order,
      onTap: () => context.router.push(OrderDetailsRoute(orderId: order.id)),
      bottomActions: _buildActions(context),
    );
  }

  Widget? _buildActions(BuildContext context) {
    final colors = AppColors.of(context);

    switch (order.status) {
      case OrderStatus.newOrder:
        return Row(
          children: [
            Expanded(
              flex: 2,
              child: AsyncButton(
                text: 'تأكيد الطلب',
                bgColor: colors.sellerOrange,
                txtColor: colors.white,
                height: 44,
                onPressed: onPrimaryAction,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _OrderOutlinedButton(
                text: 'رفض',
                borderColor: colors.dangerColor,
                textColor: colors.dangerColor,
                onTap: () => RejectOrderBottomSheet.show(
                  context,
                  (reason) => onReject?.call(reason) ?? Future.value(),
                ),
              ),
            ),
          ],
        );
      case OrderStatus.confirmed:
        return AsyncButton(
          text: 'بدء التجهيز',
          bgColor: colors.sellerOrange,
          txtColor: colors.white,
          height: 44,
          onPressed: onPrimaryAction,
        );
      case OrderStatus.processing:
        return AsyncButton(
          text: 'إضافة شحن',
          bgColor: colors.sellerOrange,
          txtColor: colors.white,
          height: 44,
          onPressed: onPrimaryAction,
        );
      case OrderStatus.shipped:
      case OrderStatus.delivered:
        return _OrderOutlinedButton(
          text: 'عرض التفاصيل',
          borderColor: colors.disableGray,
          textColor: colors.subTextGreyColor,
          onTap: () =>
              context.router.push(OrderDetailsRoute(orderId: order.id)),
        );
      case OrderStatus.cancelled:
        return null;
    }
  }
}

class _OrderOutlinedButton extends StatelessWidget {
  const _OrderOutlinedButton({
    required this.text,
    required this.borderColor,
    required this.textColor,
    required this.onTap,
  });

  final String text;
  final Color borderColor;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(Dimens.buttonBorderRadius).r,
        ),
        child: Text(
          text,
          style: AppTextStyle.s14_w500(color: textColor),
        ),
      ),
    );
  }
}
