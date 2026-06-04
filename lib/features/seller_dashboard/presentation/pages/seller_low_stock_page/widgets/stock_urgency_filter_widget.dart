part of 'seller_low_stock_widgets_imports.dart';

class StockUrgencyFilterWidget extends StatelessWidget {
  const StockUrgencyFilterWidget({super.key, required this.filterCubit});

  final GenericBloc<StockUrgencyFilter> filterCubit;

  static const List<_FilterItem> _items = [
    _FilterItem(label: 'الكل', value: StockUrgencyFilter.all),
    _FilterItem(label: 'حرج ≤2', value: StockUrgencyFilter.critical),
    _FilterItem(label: 'منخفض 3–5', value: StockUrgencyFilter.low),
    _FilterItem(label: 'تحذير 6–10', value: StockUrgencyFilter.warning),
  ];

  static Color _colorFor(StockUrgencyFilter v, AppColors colors) {
    switch (v) {
      case StockUrgencyFilter.all:
        return colors.orderStatusProcessing;
      case StockUrgencyFilter.critical:
        return colors.snackBarRedError;
      case StockUrgencyFilter.low:
        return colors.sellerOrange;
      case StockUrgencyFilter.warning:
        return colors.snackBarYellowAlert;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocBuilder<GenericBloc<StockUrgencyFilter>,
        GenericState<StockUrgencyFilter>>(
      bloc: filterCubit,
      builder: (context, state) {
        final selected = state.data;

        return SizedBox(
          height: 30.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: _items.length,
            separatorBuilder: (_, __) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              final item = _items[index];
              final isActive = selected == item.value;
              final activeColor = _colorFor(item.value, colors);

              return GestureDetector(
                onTap: () => filterCubit.onUpdateData(item.value),
                child: AnimatedContainer(
                  alignment: Alignment.center,
                  duration: const Duration(milliseconds: 200),
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isActive ? activeColor : colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: isActive
                          ? activeColor
                          : colors.disableGray.withValues(alpha: 0.5),
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: activeColor.withValues(alpha: 0.25),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            )
                          ]
                        : [],
                  ),
                  child: Text(
                    item.label,
                    style: AppTextStyle.s13_w500(
                      color:
                          isActive ? Colors.white : colors.subTextGreyColor,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _FilterItem {
  final String label;
  final StockUrgencyFilter value;

  const _FilterItem({required this.label, required this.value});
}
