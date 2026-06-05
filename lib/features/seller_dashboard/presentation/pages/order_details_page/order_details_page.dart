part of 'order_details_page_imports.dart';

@RoutePage()
class OrderDetailsPage extends StatefulWidget {
  final String orderId;

  const OrderDetailsPage({super.key, required this.orderId});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  late final OrderDetailsPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OrderDetailsPageController()..init();
    _controller.loadOrder(widget.orderId);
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
      body: BlocBuilder<BaseBloc<OrderEntity>, BaseState<OrderEntity>>(
        bloc: _controller.bloc,
        builder: (context, state) {
          return state.when(
            init: () => const SizedBox.shrink(),
            loading: () => _buildShimmer(colors),
            success: (_, order) {
              if (order == null) return const SizedBox.shrink();
              return _buildContent(colors, order);
            },
            failure: (error, retry) =>
                _buildError(colors, error.message, retry),
          );
        },
      ),
    );
  }

  // ─── Main Content ────────────────────────────────────────────────────────

  Widget _buildContent(AppColors colors, OrderEntity order) {
    final statusColor = _statusColor(order.status, colors);
    final actionLabel = _controller.actionLabel(order.status);

    return Stack(
      children: [
        CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildHeader(colors, order, statusColor),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // White curved panel overlapping header
                  Transform.translate(
                    offset: const Offset(0, -24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.background,
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28.r)),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 20.h),
                          OrderStatusStepperWidget(
                              status: order.status,
                              statusColor: statusColor,
                              statusTimestamps: order.statusTimestamps),
                          SizedBox(height: 16.h),
                          OrderBuyerCardWidget(order: order),
                          SizedBox(height: 16.h),
                          if (order.items.isNotEmpty) ...[
                            OrderItemsSectionWidget(items: order.items),
                            SizedBox(height: 16.h),
                          ],
                          OrderPricingSectionWidget(
                              order: order, statusColor: statusColor),
                          SizedBox(
                              height: actionLabel != null ? 110.h : 40.h),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (actionLabel != null)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomAction(colors, order, actionLabel, statusColor),
          ),
      ],
    );
  }

  // ─── Header ──────────────────────────────────────────────────────────────

  SliverAppBar _buildHeader(
      AppColors colors, OrderEntity order, Color statusColor) {
    return SliverAppBar(
      expandedHeight: 230.h,
      pinned: true,
      elevation: 0,
      backgroundColor: statusColor,
      leading: Padding(
        padding: EdgeInsets.all(8.r),
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            decoration: BoxDecoration(
              color: colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.arrow_back_ios_new_rounded,
                color: colors.white, size: 18.r),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                statusColor,
                statusColor.withValues(alpha: 0.8),
                statusColor.withValues(alpha: 0.65),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 52.h, 20.w, 36.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Status badge
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                          color: colors.white.withValues(alpha: 0.5)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6.r,
                          height: 6.r,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          _statusLabel(order.status),
                          style: AppTextStyle.s11_w500(color: colors.white),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  // Order number
                  Text(
                    order.orderNumber,
                    style: AppTextStyle.s26_w700(color: colors.white),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    _formatDate(order.createdAt),
                    style: AppTextStyle.s12_w400(
                        color: colors.white.withValues(alpha: 0.75)),
                  ),
                  SizedBox(height: 16.h),
                  // Info row
                  Row(
                    children: [
                      _headerChip(
                          colors, Icons.person_outline, order.buyerName),
                      SizedBox(width: 10.w),
                      _headerChip(
                          colors,
                          Icons.shopping_bag_outlined,
                          '${order.itemsCount} منتجات'),
                      const Spacer(),
                      Text(
                        '${order.totalAmount.toStringAsFixed(0)} ج.م',
                        style:
                            AppTextStyle.s20_w700(color: colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerChip(AppColors colors, IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: colors.white, size: 13.r),
          SizedBox(width: 4.w),
          Text(label, style: AppTextStyle.s11_w400(color: colors.white)),
        ],
      ),
    );
  }

  // ─── Bottom Action ────────────────────────────────────────────────────────

  Widget _buildBottomAction(AppColors colors, OrderEntity order, String label,
      Color statusColor) {
    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      child: Container(
        padding: EdgeInsets.fromLTRB(
            20.w, 16.h, 20.w, 16.h + MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(
          color: colors.white,
          boxShadow: [
            BoxShadow(
              color: statusColor.withValues(alpha: 0.12),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: AsyncButton(
          text: label,
          bgColor: statusColor,
          txtColor: colors.white,
          onPressed: () => _controller.advanceStatus(context),
        ),
      ),
    );
  }

  // ─── Shimmer ──────────────────────────────────────────────────────────────

  Widget _buildShimmer(AppColors colors) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 230.h,
          pinned: true,
          backgroundColor: colors.disableGray,
          leading: Padding(
            padding: EdgeInsets.all(8.r),
            child: Container(
              decoration: BoxDecoration(
                color: colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(Icons.arrow_back_ios_new_rounded,
                    color: colors.white, size: 18.r),
              ),
            ),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: BaseShimmerWidget(
                child: Container(color: colors.greyWhite)),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _shimmerBox(colors, 160.h),
              SizedBox(height: 16.h),
              _shimmerBox(colors, 140.h),
              SizedBox(height: 16.h),
              _shimmerBox(colors, 200.h),
              SizedBox(height: 16.h),
              _shimmerBox(colors, 120.h),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _shimmerBox(AppColors colors, double height) {
    return BaseShimmerWidget(
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
    );
  }

  // ─── Error ────────────────────────────────────────────────────────────────

  Widget _buildError(AppColors colors, String message, VoidCallback retry) {
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(backgroundColor: colors.background, elevation: 0,
          leading: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Icon(Icons.arrow_back_ios_new_rounded,
                color: colors.textColor, size: 20.r),
          )),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded,
                color: colors.disableGray, size: 64.r),
            SizedBox(height: 16.h),
            Text('حدث خطأ', style: AppTextStyle.s16_w700(color: colors.textColor)),
            SizedBox(height: 6.h),
            Text(message,
                style: AppTextStyle.s13_w400(
                    color: colors.subTextGreyColor),
                textAlign: TextAlign.center),
            SizedBox(height: 24.h),
            AsyncButton(
              text: 'إعادة المحاولة',
              bgColor: colors.primary,
              txtColor: colors.white,
              width: 180.w,
              onPressed: () async => retry(),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  Color _statusColor(OrderStatus status, AppColors colors) {
    switch (status) {
      case OrderStatus.newOrder:      return colors.orderStatusNew;
      case OrderStatus.confirmed:     return colors.orderStatusConfirmed;
      case OrderStatus.processing:    return colors.orderStatusProcessing;
      case OrderStatus.shipped:       return colors.orderStatusShipped;
      case OrderStatus.delivered:     return colors.orderStatusDelivered;
      case OrderStatus.cancelled:     return colors.orderStatusCancelled;
    }
  }

  String _statusLabel(OrderStatus status) {
    switch (status) {
      case OrderStatus.newOrder:    return 'جديد';
      case OrderStatus.confirmed:   return 'مؤكد';
      case OrderStatus.processing:  return 'قيد التجهيز';
      case OrderStatus.shipped:     return 'مشحون';
      case OrderStatus.delivered:   return 'مُسلَّم';
      case OrderStatus.cancelled:   return 'ملغي';
    }
  }

  String _formatDate(DateTime d) {
    const months = [
      'يناير','فبراير','مارس','أبريل','مايو','يونيو',
      'يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}  '
        '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }
}
