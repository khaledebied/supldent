part of 'seller_all_orders_page_imports.dart';

@RoutePage()
class SellerAllOrdersPage extends StatefulWidget {
  const SellerAllOrdersPage({super.key});

  @override
  State<SellerAllOrdersPage> createState() => _SellerAllOrdersPageState();
}

class _SellerAllOrdersPageState extends State<SellerAllOrdersPage> {
  late final SellerAllOrdersPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerAllOrdersPageController();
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
      appBar: const DefaultAppBar(title: 'جميع الطلبات'),
      body: Column(
        children: [
          SizedBox(height: 12.h),
          OrderStatusFilterTabWidget(filterCubit: _controller.filterCubit),
          SizedBox(height: 12.h),
          Expanded(
            child: BlocBuilder<GenericBloc<OrderStatus?>,
                GenericState<OrderStatus?>>(
              bloc: _controller.filterCubit,
              builder: (context, state) {
                final orders = _controller.filteredOrders(state.data);

                if (orders.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 64.r,
                          color: colors.disableGray,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          'لا توجد طلبات',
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
                      OrderListItemWidget(order: orders[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
