part of 'seller_payouts_page_widgets_imports.dart';

class BalanceCardsRowWidget extends StatelessWidget {
  final SellerPayoutsEntity entity;

  const BalanceCardsRowWidget({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Row(
        children: [
          Expanded(
            child: _BalanceCard(
              label: 'الرصيد المتاح',
              amount: entity.availableBalance,
              color: colors.tealColor,
              subtitle: 'اسحب الآن',
              subtitleIsAction: true,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: _BalanceCard(
              label: 'قيد المراجعة',
              amount: entity.pendingBalance,
              color: colors.sellerAmberGradientStart,
              subtitle: 'يُفرج عنه خلال ٧ أيام',
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: _BalanceCard(
              label: 'إجمالي المسحوب',
              amount: entity.totalWithdrawn,
              color: colors.disableGray,
              subtitle: 'إجمالي',
            ),
          ),
        ],
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final String subtitle;
  final bool subtitleIsAction;

  const _BalanceCard({
    required this.label,
    required this.amount,
    required this.color,
    required this.subtitle,
    this.subtitleIsAction = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyle.s10_w500(color: color),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 6.h),
          Text(
            '${amount.toStringAsFixed(0)} ج.م',
            style: AppTextStyle.s14_w700(color: color),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            style: subtitleIsAction
                ? AppTextStyle.s10_w500(color: colors.tealColor)
                : AppTextStyle.s9_w400(color: colors.subTextGreyColor),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
