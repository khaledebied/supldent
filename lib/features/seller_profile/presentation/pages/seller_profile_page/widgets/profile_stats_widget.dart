part of 'seller_profile_page_widgets_imports.dart';

class ProfileStatsWidget extends StatelessWidget {
  const ProfileStatsWidget({
    super.key,
    required this.ordersCount,
    required this.productsCount,
    required this.memberSince,
  });

  final int ordersCount;
  final int productsCount;
  final String memberSince;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _StatItem(
            value: '$ordersCount',
            label: 'طلب',
            icon: Icons.receipt_long_outlined,
            colors: colors,
          ),
          _VerticalDivider(colors: colors),
          _StatItem(
            value: '$productsCount',
            label: 'منتج',
            icon: Icons.inventory_2_outlined,
            colors: colors,
          ),
          _VerticalDivider(colors: colors),
          _StatItem(
            value: memberSince,
            label: 'عضو منذ',
            icon: Icons.calendar_today_outlined,
            colors: colors,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.colors,
  });

  final String value;
  final String label;
  final IconData icon;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: colors.sellerOrange, size: 22.r),
          SizedBox(height: 6.h),
          Text(
            value,
            style: AppTextStyle.s16_w700(color: colors.textColor),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: AppTextStyle.s11_w400(color: colors.subTextGreyColor),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider({required this.colors});

  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 40.h, color: colors.greyWhite);
  }
}
