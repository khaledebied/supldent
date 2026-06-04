part of 'seller_all_orders_page_widgets_imports.dart';

class OrderStatusFilterTabWidget extends StatelessWidget {
  const OrderStatusFilterTabWidget({
    super.key,
    required this.filterCubit,
  });

  final GenericBloc<OrderStatus?> filterCubit;

  static const List<_FilterItem> _filters = [
    _FilterItem(label: 'الكل', status: null),
    _FilterItem(label: 'جديد', status: OrderStatus.newOrder),
    _FilterItem(label: 'مؤكد', status: OrderStatus.confirmed),
    _FilterItem(label: 'جاري', status: OrderStatus.processing),
    _FilterItem(label: 'مشحون', status: OrderStatus.shipped),
    _FilterItem(label: 'مسلّم', status: OrderStatus.delivered),
    _FilterItem(label: 'ملغي', status: OrderStatus.cancelled),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocBuilder<GenericBloc<OrderStatus?>, GenericState<OrderStatus?>>(
      bloc: filterCubit,
      builder: (context, state) {
        final selected = state.data;

        return SizedBox(
          height: 30.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: _filters.length,
            separatorBuilder: (_, __) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              final item = _filters[index];
              final isActive = selected == item.status;

              return GestureDetector(
                onTap: () => filterCubit.onUpdateData(item.status),
                child: AnimatedContainer(
                  alignment: Alignment.center,
                  duration: const Duration(milliseconds: 200),
                  padding:
                      EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isActive ? colors.primary : colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: isActive
                          ? colors.primary
                          : colors.disableGray.withValues(alpha: 0.5),
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: colors.primary.withValues(alpha: 0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            )
                          ]
                        : [],
                  ),
                  child: Text(
                    item.label,
                    style: AppTextStyle.s13_w500(
                      color: isActive ? Colors.white : colors.subTextGreyColor,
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
  final OrderStatus? status;

  const _FilterItem({required this.label, required this.status});
}
