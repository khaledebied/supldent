part of 'seller_products_page_imports.dart';

@RoutePage()
class SellerProductsPage extends StatefulWidget {
  final bool showBack;

  const SellerProductsPage({super.key, this.showBack = true});

  @override
  State<SellerProductsPage> createState() => _SellerProductsPageState();
}

class _SellerProductsPageState extends State<SellerProductsPage> {
  late final SellerProductsPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerProductsPageController()..init();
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
          _buildHeader(colors),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SearchFormField(
              searchHint: 'ابحث عن منتج...',
              onChange: _controller.onSearch,

            ),
          ),
          SizedBox(height: 12.h),
          BlocBuilder<ProductFilterCubit, GenericState<ProductStatusFilter>>(
            bloc: _controller.filterCubit,
            builder: (_, state) => ProductFilterChipWidget(
              selectedFilter: state.data,
              onFilterChanged: _controller.onFilterChanged,
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(child: _buildProductList(colors)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _controller.navigateToAddProduct(context),
        backgroundColor: colors.sellerOrange,
        icon: Icon(Icons.add, color: colors.white),
        label: Text(
          'إضافة منتج',
          style: AppTextStyle.s14_w500(color: colors.white),
        ),
      ),
    );
  }

  Widget _buildHeader(AppColors colors) {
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
          if (widget.showBack)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.arrow_back, color: colors.white),
            )
          else
            SizedBox(width: 16.w),
          Expanded(
            child: Text(
              'منتجاتي',
              style: AppTextStyle.s20_w700(color: colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          Tooltip(
            message: 'استيراد منتجات',
            child: IconButton(
              onPressed: () => _controller.navigateToBulkImport(context),
              icon: Icon(Icons.upload_file_outlined, color: colors.white, size: 22.r),
            ),
          ),
          BlocBuilder<ProductListBloc, BaseState<List<SellerProductEntity>>>(
            bloc: _controller.listBloc,
            builder: (_, state) {
              final count = state.maybeWhen(
                success: (_, list) => list?.length ?? 0,
                orElse: () => 0,
              );
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  '$count',
                  style: AppTextStyle.s14_w700(color: colors.white),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProductList(AppColors colors) {
    return BlocBuilder<ProductListBloc, BaseState<List<SellerProductEntity>>>(
      bloc: _controller.listBloc,
      builder: (context, state) {
        return state.when(
          init: () => const SizedBox.shrink(),
          loading: () => _buildShimmer(colors),
          success: (_, products) {
            if (products == null || products.isEmpty) {
              return _buildEmptyState(colors);
            }
            return ListView.builder(
              padding: EdgeInsets.only(bottom: 80.h),
              itemCount: products.length,
              itemBuilder: (_, index) {
                final product = products[index];
                return ProductListItemWidget(
                  product: product,
                  onEdit: () =>
                      _controller.navigateToEditProduct(context, product),
                  onDelete: () => _controller.deleteProduct(product.id),
                  onDuplicate: () => _controller.duplicateProduct(product),
                  onTogglePause: () => _controller.togglePause(product),
                );
              },
            );
          },
          failure: (error, retry) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  error.message,
                  style: AppTextStyle.s14_w400(color: colors.dangerColor),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12.h),
                TextButton(
                  onPressed: retry,
                  child: Text('إعادة المحاولة',
                      style: AppTextStyle.s14_w500(color: colors.sellerOrange)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(AppColors colors) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inventory_2_outlined,
              size: 80.r, color: colors.disableGray),
          SizedBox(height: 16.h),
          Text(
            'لا توجد منتجات بعد',
            style: AppTextStyle.s16_w700(color: colors.textGreyColor),
          ),
          SizedBox(height: 8.h),
          Text(
            'ابدأ بإضافة منتجك الأول',
            style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
          ),
          SizedBox(height: 24.h),
          ElevatedButton(
            onPressed: () => _controller.navigateToAddProduct(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.sellerOrange,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              'أضف منتجك الأول',
              style: AppTextStyle.s14_w500(color: colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmer(AppColors colors) {
    return ListView.builder(
      itemCount: 5,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemBuilder: (_, __) => Container(
        height: 80.h,
        margin: EdgeInsets.only(bottom: 10.h),
        child: BaseShimmerWidget(
          child: Container(
            decoration: BoxDecoration(
              color: colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        ),
      ),
    );
  }
}
