part of 'seller_all_orders_page_widgets_imports.dart';

class SellerOrdersTabBarWidget extends StatelessWidget {
  const SellerOrdersTabBarWidget({
    super.key,
    required this.activeTab,
    required this.counts,
    required this.onTabTap,
  });

  final int activeTab;
  final List<int> counts;
  final ValueChanged<int> onTabTap;

  static const _labels = ['جديد', 'قيد التنفيذ', 'تم الشحن', 'مكتمل'];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      color: colors.white,
      child: Row(
        children: List.generate(
          4,
          (i) => Expanded(
            child: _SellerOrdersTabItem(
              label: _labels[i],
              count: counts[i],
              isActive: activeTab == i,
              onTap: () => onTabTap(i),
              colors: colors,
            ),
          ),
        ),
      ),
    );
  }
}

class _SellerOrdersTabItem extends StatelessWidget {
  const _SellerOrdersTabItem({
    required this.label,
    required this.count,
    required this.isActive,
    required this.onTap,
    required this.colors,
  });

  final String label;
  final int count;
  final bool isActive;
  final VoidCallback onTap;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? colors.sellerOrange : Colors.transparent,
              width: 2.5,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (count > 0 && isActive)
              Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
                margin: EdgeInsets.only(bottom: 3.h),
                decoration: BoxDecoration(
                  color: colors.sellerOrange,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  '$count',
                  style: AppTextStyle.s10_w700(color: colors.white),
                ),
              ),
            Text(
              label,
              style: isActive
                  ? AppTextStyle.s12_w500(color: colors.sellerOrange)
                  : AppTextStyle.s12_w400(color: colors.subTextGreyColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
