part of 'seller_inventory_page_imports.dart';

@RoutePage()
class SellerInventoryPage extends StatefulWidget {
  const SellerInventoryPage({super.key});

  @override
  State<SellerInventoryPage> createState() => _SellerInventoryPageState();
}

class _SellerInventoryPageState extends State<SellerInventoryPage> {
  late final SellerInventoryPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerInventoryPageController()..init();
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

          // Summary row — always visible, sourced from allItemsCubit (not filter-dependent)
          BlocBuilder<GenericBloc<List<InventoryItemEntity>>,
              GenericState<List<InventoryItemEntity>>>(
            bloc: _controller.allItemsCubit,
            builder: (context, allState) =>
                _buildSummaryRow(colors, allState.data),
          ),

          // Filter chips + search — always visible
          _buildFilterAndSearch(colors),

          // List area only — shows shimmer while loading, items when ready
          Expanded(
            child: BlocBuilder<InventoryBloc,
                BaseState<List<InventoryItemEntity>>>(
              bloc: _controller.bloc,
              builder: (context, state) {
                if (state.isLoading) {
                  return const SingleChildScrollView(
                    physics: NeverScrollableScrollPhysics(),
                    child: InventoryListShimmerWidget(),
                  );
                }
                if (state.isFailure) {
                  return _buildError(colors);
                }
                final items = state.data ?? [];
                if (items.isEmpty) {
                  return _buildEmpty(colors);
                }
                return RefreshIndicator(
                  onRefresh: () => _controller.bloc.loadInventory(
                    filter: _controller.filterCubit.state.data,
                  ),
                  child: ListView(
                    padding: EdgeInsets.only(bottom: 24.h),
                    children: [
                      ...items.map(
                        (item) => InventoryItemCardWidget(
                          item: item,
                          onSave: (qty) =>
                              _controller.onSaveStock(item.productId, qty),
                        ),
                      ),
                      _buildBulkButton(colors, items),
                      AlertSettingsSectionWidget(
                        thresholdCubit: _controller.alertThresholdCubit,
                        autoHideCubit: _controller.autoHideCubit,
                        onThresholdChanged: _controller.onThresholdChanged,
                        onAutoHideToggle: _controller.onAutoHideToggle,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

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
          IconButton(
            onPressed: () => context.router.maybePop(),
            icon: Icon(Icons.arrow_back, color: colors.white),
          ),
          Expanded(
            child: Text(
              'المخزون',
              style: AppTextStyle.s20_w700(color: colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 48.w),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
      AppColors colors, List<InventoryItemEntity> allItems) {
    final total = allItems.length;
    final lowStock = allItems
        .where((i) => i.currentStock > 0 && i.currentStock < i.threshold)
        .length;
    final outOfStock = allItems.where((i) => i.currentStock == 0).length;

    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Row(
        children: [
          Expanded(
            child: InventorySummaryCardWidget(
              label: 'إجمالي المنتجات',
              count: total,
              color: colors.tealColor,
              onTap: () => _controller.onFilterChanged(InventoryFilter.all),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: InventorySummaryCardWidget(
              label: 'كمية منخفضة',
              count: lowStock,
              color: colors.sellerAmberGradientStart,
              onTap: () =>
                  _controller.onFilterChanged(InventoryFilter.lowStock),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: InventorySummaryCardWidget(
              label: 'نفذت الكمية',
              count: outOfStock,
              color: colors.snackBarRedError,
              onTap: () =>
                  _controller.onFilterChanged(InventoryFilter.outOfStock),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterAndSearch(AppColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<GenericBloc<InventoryFilter>,
            GenericState<InventoryFilter>>(
          bloc: _controller.filterCubit,
          builder: (context, state) {
            return AppFilterChipList<InventoryFilter>(
              items: const [
                (InventoryFilter.all, 'الكل'),
                (InventoryFilter.lowStock, 'كمية منخفضة'),
                (InventoryFilter.outOfStock, 'نفذت الكمية'),
              ],
              selected: state.data,
              onSelected: _controller.onFilterChanged,
              activeColor: colors.sellerOrange,
            );
          },
        ),
        SizedBox(height: 12.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SearchFormField(
            searchHint: 'ابحث عن منتج...',
            onChange: _controller.onSearch,
          ),
        ),
        SizedBox(height: 12.h),
      ],
    );
  }

  Widget _buildBulkButton(AppColors colors, List<InventoryItemEntity> items) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: colors.sellerOrange),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 14.h),
        ),
        onPressed: () => _showBulkUpdateSheet(context, colors, items),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.edit_note_rounded, color: colors.sellerOrange),
            SizedBox(width: 8.w),
            Text(
              'تحديث المخزون دفعة واحدة',
              style: AppTextStyle.s14_w700(color: colors.sellerOrange),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(AppColors colors) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 48.r, color: colors.dangerColor),
          SizedBox(height: 12.h),
          Text(
            'فشل تحميل المخزون',
            style: AppTextStyle.s14_w500(color: colors.textColor),
          ),
          SizedBox(height: 12.h),
          TextButton(
            onPressed: () => _controller.bloc.loadInventory(),
            child: Text(
              'إعادة المحاولة',
              style: AppTextStyle.s14_w500(color: colors.sellerOrange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(AppColors colors) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inventory_2_outlined, size: 64.r, color: colors.disableGray),
          SizedBox(height: 12.h),
          Text(
            'لا توجد منتجات',
            style: AppTextStyle.s16_w500(color: colors.subTextGreyColor),
          ),
        ],
      ),
    );
  }

  void _showBulkUpdateSheet(
    BuildContext context,
    AppColors colors,
    List<InventoryItemEntity> items,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => BulkUpdateSheetWidget(
        items: items,
        onSaveAll: _controller.onBulkUpdate,
      ),
    );
  }
}
