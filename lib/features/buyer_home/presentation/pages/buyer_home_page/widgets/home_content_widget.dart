part of 'buyer_home_page_widgets_imports.dart';

class HomeContentWidget extends StatefulWidget {
  final HomeEntity entity;
  final BannerCubit bannerCubit;
  final AddToCartCubit cartCubit;
  final void Function(int count) onBannerDataReady;
  final void Function(int index) onBannerSwipe;
  final Future<void> Function(String productId) onAddToCart;

  const HomeContentWidget({
    super.key,
    required this.entity,
    required this.bannerCubit,
    required this.cartCubit,
    required this.onBannerDataReady,
    required this.onBannerSwipe,
    required this.onAddToCart,
  });

  @override
  State<HomeContentWidget> createState() => _HomeContentWidgetState();
}

class _HomeContentWidgetState extends State<HomeContentWidget> {
  bool _bannersInitialized = false;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    if (!_bannersInitialized) {
      _bannersInitialized = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onBannerDataReady(widget.entity.banners.length);
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Featured Banners
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: FeaturedBannerWidget(
            banners: widget.entity.banners,
            cubit: widget.bannerCubit,
            onBannerSwipe: widget.onBannerSwipe,
            onBannerTap: (_) {},
          ),
        ),
        SizedBox(height: 20.h),

        // Categories
        SectionHeaderWidget(
          title: 'الأقسام',
          actionLabel: 'عرض الكل',
          onActionTap: () => context.router.push(
            CategoriesRoute(categories: widget.entity.categories),
          ),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 100.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: widget.entity.categories.length,
            separatorBuilder: (_, __) => SizedBox(width: 10.w),
            itemBuilder: (_, i) {
              final cat = widget.entity.categories[i];
              return CategoryChipWidget(
                category: cat,
                onTap: () => context.router.push(CatalogRoute(
                  categoryId: cat.id,
                  categoryTitle: cat.name,
                )),
              );
            },
          ),
        ),
        SizedBox(height: 20.h),

        // Deals
        if (widget.entity.hasActiveDeals) ...[
          BlocBuilder<AddToCartCubit, GenericState<Map<String, CartButtonState>>>(
            bloc: widget.cartCubit,
            builder: (context, cartState) => DealsSectionWidget(
              deals: widget.entity.dealsProducts,
              endTime: widget.entity.dealsEndTime!,
              cartStates: cartState.data,
              onCartTap: widget.onAddToCart,
              onFavoriteTap: (_) {},
            ),
          ),
          SizedBox(height: 20.h),
        ],

        // Latest Products
        SectionHeaderWidget(
          title: 'أحدث المنتجات',
          actionLabel: 'عرض الكل',
          onActionTap: () => context.router.push(CatalogRoute()),
        ),
        SizedBox(height: 12.h),
        BlocBuilder<AddToCartCubit, GenericState<Map<String, CartButtonState>>>(
          bloc: widget.cartCubit,
          builder: (context, cartState) => SizedBox(
            height: 230.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: widget.entity.latestProducts.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (_, i) {
                final p = widget.entity.latestProducts[i];
                return SizedBox(
                  width: 160.w,
                  child: ProductCardWidget(
                    product: p,
                    cartState: cartState.data[p.id] ?? CartButtonState.idle,
                    onTap: () {},
                    onCartTap: () => widget.onAddToCart(p.id),
                    onFavoriteTap: () {},
                    isCompact: true,
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 20.h),

        // View More button
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GestureDetector(
            onTap: () => context.router.push(CatalogRoute()),
            child: Container(
              height: 48.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, colors.tealColor],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                ),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.30),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'عرض المزيد من المنتجات',
                    style: AppTextStyle.s14_w500(color: Colors.white),
                  ),
                  SizedBox(width: 6.w),
                  Icon(Icons.arrow_forward_ios_rounded,
                      color: Colors.white, size: 13.r),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 28.h),
      ],
    );
  }
}
