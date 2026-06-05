part of 'seller_dashboard_page_widgets_imports.dart';

class DashboardHomeWidget extends StatefulWidget {
  const DashboardHomeWidget({
    super.key,
    required this.bloc,
    required this.periodCubit,
  });

  final SellerDashboardBloc bloc;
  final ChartPeriodCubit periodCubit;

  @override
  State<DashboardHomeWidget> createState() => _DashboardHomeWidgetState();
}

class _DashboardHomeWidgetState extends State<DashboardHomeWidget> {
  final _scrollController = ScrollController();
  bool _isCollapsed = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final threshold = 160.h - kToolbarHeight;
    final collapsed =
        _scrollController.hasClients && _scrollController.offset > threshold;
    if (collapsed != _isCollapsed) {
      setState(() => _isCollapsed = collapsed);
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SellerDashboardBloc, BaseState<SellerDashboardEntity>>(
      bloc: widget.bloc,
      builder: (ctx, state) {
        final colors = AppColors.of(ctx);
        final entity = state.maybeWhen(
          success: (_, e) => e,
          orElse: () => null,
        );
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        final storeName = entity?.storeName ?? '...';
        final notificationCount = entity?.notificationCount ?? 0;

        return RefreshIndicator(
          onRefresh: () => widget.bloc.loadDashboard(),
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              // ── Collapsible header ────────────────────────────────────
              SliverAppBar(
                expandedHeight: 120.h,
                pinned: true,
                stretch: true,
                elevation: 2,
                automaticallyImplyLeading: false,
                backgroundColor: colors.sellerOrangeDark,
                centerTitle: false,
                titleSpacing: 16.w,
                // Store name fades in at start (right in RTL) when collapsed
                title: AnimatedOpacity(
                  opacity: _isCollapsed ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 220),
                  child: Text(
                    storeName,
                    style: const AppTextStyle.s16_w700(color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // Notification bell fades in at end (left in RTL) when collapsed
                actions: [
                  AnimatedOpacity(
                    opacity: _isCollapsed ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 220),
                    child: Padding(
                      padding: EdgeInsets.only(left: 16.w, right: 4.w),
                      child: _CollapsedNotificationIcon(
                          count: notificationCount),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  stretchModes: const [StretchMode.zoomBackground],
                  background: SellerHeaderWidget(
                    storeName: storeName,
                    notificationCount: notificationCount,
                  ),
                ),
              ),

              // ── KPI cards ─────────────────────────────────────────────
              // SliverToBoxAdapter(child: SizedBox(height: 20.h)),
              SliverToBoxAdapter(
                child: isLoading || entity == null
                    ? const KpiShimmerWidget()
                    : KpiGridWidget(entity: entity),
              ),

              // ── Inventory management section ──────────────────────────
              if (entity != null) ...[
                SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                SliverToBoxAdapter(
                  child: InventoryDashboardSectionWidget(
                    totalProducts: entity.totalProducts,
                    lowStockProducts: entity.lowStockProducts,
                  ),
                ),
              ],

              // ── Pending orders ────────────────────────────────────────
              if (entity != null) ...[
                SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                SliverToBoxAdapter(
                  child: PendingOrdersSectionWidget(
                    entity: entity,
                    bloc: widget.bloc,
                    onViewAll: () => ctx.router
                        .push(const SellerAllPendingOrdersRoute()),
                  ),
                ),
              ],

              // ── Revenue chart ─────────────────────────────────────────
              if (entity != null) ...[
                SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                SliverToBoxAdapter(
                  child: RevenueChartWidget(
                    chartData: entity.revenueChart,
                    periodCubit: widget.periodCubit,
                  ),
                ),
              ],

              // ── Recent orders ─────────────────────────────────────────
              if (entity != null) ...[
                SliverToBoxAdapter(child: SizedBox(height: 16.h)),
                SliverToBoxAdapter(
                  child: RecentOrdersSectionWidget(
                    orders: entity.recentOrders,
                    onViewAll: () =>
                        ctx.router.push(SellerAllOrdersRoute()),
                  ),
                ),
              ],

              SliverToBoxAdapter(child: SizedBox(height: 32.h)),
            ],
          ),
        );
      },
    );
  }
}

class _CollapsedNotificationIcon extends StatelessWidget {
  const _CollapsedNotificationIcon({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.push(const NotificationsRoute()),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(Icons.notifications_none_rounded,
              color: Colors.white, size: 26.r),
          if (count > 0)
            Positioned(
              top: -1,
              left: -1,
              child: Container(
                padding: EdgeInsets.all(3.r),
                decoration: BoxDecoration(
                  color: AppColors.of(context).snackBarRedError,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
