part of 'seller_all_pending_orders_page_imports.dart';

@RoutePage()
class SellerAllPendingOrdersPage extends StatefulWidget {
  const SellerAllPendingOrdersPage({super.key});

  @override
  State<SellerAllPendingOrdersPage> createState() =>
      _SellerAllPendingOrdersPageState();
}

class _SellerAllPendingOrdersPageState
    extends State<SellerAllPendingOrdersPage> {
  late final SellerAllPendingOrdersPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerAllPendingOrdersPageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: const DefaultAppBar(title: 'طلبات تحتاج تأكيد'),
      body: Column(
        children: [
          SizedBox(height: 12.h),
          PendingOrderTimeFilterWidget(filterCubit: _controller.filterCubit),
          SizedBox(height: 12.h),
          Expanded(
            child: BlocBuilder<GenericBloc<List<OrderEntity>>,
                GenericState<List<OrderEntity>>>(
              bloc: _controller.ordersCubit,
              builder: (context, ordersState) {
                return BlocBuilder<GenericBloc<PendingOrderTimeFilter>,
                    GenericState<PendingOrderTimeFilter>>(
                  bloc: _controller.filterCubit,
                  builder: (context, filterState) {
                    final orders =
                        _controller.filteredOrders(filterState.data);

                    if (orders.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle_outline_rounded,
                              size: 64.r,
                              color: colors.green,
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              'كل الطلبات محدثة',
                              style: AppTextStyle.s16_w500(
                                  color: colors.subTextGreyColor),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.only(bottom: 24.h),
                      itemCount: orders.length,
                      itemBuilder: (context, index) =>
                          PendingOrderFullCardWidget(
                        order: orders[index],
                        onConfirm: () =>
                            _controller.confirmOrder(orders[index].id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
