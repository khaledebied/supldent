part of 'seller_all_orders_page_imports.dart';

@RoutePage()
class SellerAllOrdersPage extends StatefulWidget {
  final bool isEmbedded;
  final GenericBloc<int>? newOrdersCountCubit;

  const SellerAllOrdersPage({
    super.key,
    this.isEmbedded = false,
    this.newOrdersCountCubit,
  });

  @override
  State<SellerAllOrdersPage> createState() => _SellerAllOrdersPageState();
}

class _SellerAllOrdersPageState extends State<SellerAllOrdersPage> {
  late final SellerAllOrdersPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerAllOrdersPageController()
      ..init(externalCountCubit: widget.newOrdersCountCubit);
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
      body: Column(
        children: [
          _buildHeader(context, colors),
          Expanded(child: _buildBody(colors)),
        ],
      ),
    );
  }

  // ─── Header ──────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context, AppColors colors) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12.h,
        bottom: 16.h,
        left: 16.w,
        right: 16.w,
      ),
      decoration: BoxDecoration(
        color: colors.sellerOrange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          if (!widget.isEmbedded)
            IconButton(
              onPressed: () => context.router.maybePop(),
              icon: Icon(Icons.arrow_back, color: colors.white),
            )
          else
            SizedBox(width: 16.w),
          Expanded(
            child: Text(
              'الطلبات',
              style: AppTextStyle.s20_w700(color: colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          BlocBuilder<GenericBloc<List<OrderEntity>>,
              GenericState<List<OrderEntity>>>(
            bloc: _controller.currentOrdersCubit,
            builder: (_, __) {
              final total = _controller.totalCount;
              if (total == 0) return const SizedBox.shrink();
              return Container(
                padding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  '$total',
                  style: AppTextStyle.s14_w700(color: colors.white),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── Body: tab bar + list ────────────────────────────────────────────────

  Widget _buildBody(AppColors colors) {
    return BlocBuilder<GenericBloc<List<OrderEntity>>,
        GenericState<List<OrderEntity>>>(
      bloc: _controller.currentOrdersCubit,
      builder: (context, listState) {
        final orders = listState.data;
        final tab = _controller.tabCubit.state.data;

        return Column(
          children: [
            SellerOrdersTabBarWidget(
              activeTab: tab,
              counts: List.generate(4, _controller.countForTab),
              onTabTap: _controller.onTabChanged,
            ),
            Divider(height: 1, color: colors.greyWhite),
            Expanded(
              child: orders.isEmpty
                  ? _buildEmptyState(colors, tab)
                  : RefreshIndicator(
                      color: colors.sellerOrange,
                      onRefresh: _controller.refresh,
                      child: ListView.builder(
                        padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                        itemCount: orders.length,
                        itemBuilder: (ctx, i) => OrderListItemWidget(
                          order: orders[i],
                          onPrimaryAction: _primaryAction(orders[i]),
                          onReject: orders[i].status == OrderStatus.newOrder
                              ? (reason) => _controller.rejectOrder(
                                    orders[i].id,
                                    reason,
                                  )
                              : null,
                        ),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }

  Future<void> Function()? _primaryAction(OrderEntity order) {
    switch (order.status) {
      case OrderStatus.newOrder:
        return () => _controller.confirmOrder(order.id);
      case OrderStatus.confirmed:
        return () => _controller.packOrder(order.id);
      case OrderStatus.processing:
        return () => _controller.shipOrder(order.id);
      default:
        return null;
    }
  }

  // ─── Empty state ──────────────────────────────────────────────────────────

  Widget _buildEmptyState(AppColors colors, int tab) {
    const messages = [
      'لا توجد طلبات جديدة ✓',
      'لا توجد طلبات قيد التنفيذ',
      'لا توجد طلبات مشحونة',
      'لا توجد طلبات مكتملة',
    ];
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, size: 64.r, color: colors.disableGray),
          SizedBox(height: 12.h),
          Text(
            messages[tab],
            style: AppTextStyle.s16_w500(color: colors.subTextGreyColor),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
