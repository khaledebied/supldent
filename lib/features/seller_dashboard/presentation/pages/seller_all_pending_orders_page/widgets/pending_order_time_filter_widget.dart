part of 'seller_all_pending_orders_widgets_imports.dart';

class PendingOrderTimeFilterWidget extends StatelessWidget {
  const PendingOrderTimeFilterWidget({super.key, required this.filterCubit});

  final GenericBloc<PendingOrderTimeFilter> filterCubit;

  static const List<_FilterItem> _items = [
    _FilterItem(label: 'الكل', value: PendingOrderTimeFilter.all),
    _FilterItem(label: 'اليوم', value: PendingOrderTimeFilter.today),
    _FilterItem(label: 'هذا الأسبوع', value: PendingOrderTimeFilter.thisWeek),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocBuilder<GenericBloc<PendingOrderTimeFilter>,
        GenericState<PendingOrderTimeFilter>>(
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

              return GestureDetector(
                onTap: () => filterCubit.onUpdateData(item.value),
                child: AnimatedContainer(
                  alignment: Alignment.center,
                  duration: const Duration(milliseconds: 200),
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isActive ? colors.sellerOrange : colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: isActive
                          ? colors.sellerOrange
                          : colors.disableGray.withValues(alpha: 0.5),
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: colors.sellerOrange
                                  .withValues(alpha: 0.2),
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
  final PendingOrderTimeFilter value;

  const _FilterItem({required this.label, required this.value});
}
