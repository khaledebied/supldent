part of 'catalog_page_widgets_imports.dart';

@RoutePage()
class CatalogPage extends StatefulWidget {
  final String? categoryId;
  final String? categoryTitle;

  const CatalogPage({
    super.key,
    this.categoryId,
    this.categoryTitle,
  });

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  late final CatalogPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CatalogPageController();
    _controller.init(categoryId: widget.categoryId);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _controller.catalogBloc),
        BlocProvider.value(value: _controller.filterCubit),
        BlocProvider.value(value: _controller.sortCubit),
        BlocProvider.value(value: _controller.cartCubit),
      ],
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: DefaultAppBar(
          title: widget.categoryTitle ?? 'الكتالوج',
          actions: [
            IconButton(
              onPressed: () => context.router.push(SearchRoute()),
              icon: Icon(Icons.search_rounded,
                  color: colors.textColor, size: 22.r),
            ),
          ],
        ),
        body: Stack(
          children: [
            // Pattern 1 — subtle gradient backdrop
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      colors.primary.withValues(alpha: 0.05),
                      colors.background,
                    ],
                    stops: const [0.0, 0.35],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -70.r,
              right: -70.r,
              child: _DecorativeCircle(
                size: 200.r,
                color: colors.primary.withValues(alpha: 0.05),
              ),
            ),
            Positioned(
              bottom: -50.r,
              left: -50.r,
              child: _DecorativeCircle(
                size: 160.r,
                color: colors.tealColor.withValues(alpha: 0.05),
              ),
            ),
            Column(
              children: [
                // Sort/Filter toolbar
                BlocBuilder<FilterCubit, GenericState<FilterEntity>>(
                  builder: (_, filterState) =>
                      BlocBuilder<SortCubit, GenericState<SortOption>>(
                    builder: (ctx, sortState) => _CatalogHeaderWidget(
                      categoryTitle: widget.categoryTitle,
                      selectedSort: sortState.data,
                      activeFilter: filterState.data,
                      onSortTap: () => _controller.showSort(ctx),
                      onFilterTap: () => _controller.showFilter(ctx),
                    ),
                  ),
                ),
                // Applied filter chips
                BlocBuilder<FilterCubit, GenericState<FilterEntity>>(
                  builder: (_, filterState) => Column(
                    children: [
                      if (filterState.data.hasFilters) SizedBox(height: 8.h),
                      AppliedFiltersChipsWidget(
                        filter: filterState.data,
                        onClearAll: _controller.clearFilters,
                        onTapChip: () => _controller.showFilter(context),
                      ),
                    ],
                  ),
                ),
                // Product grid
                Expanded(
                  child: BlocBuilder<CatalogBloc, GenericState<CatalogState>>(
                    builder: (_, state) {
                      final s = state.data;

                      if (s.isLoading) {
                        return const SingleChildScrollView(
                          child: CatalogShimmerWidget(),
                        );
                      }

                      if (s.hasError) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.error_outline_rounded,
                                  size: 48.r,
                                  color: colors.dangerColor
                                      .withValues(alpha: 0.5)),
                              SizedBox(height: 12.h),
                              Text(
                                'حدث خطأ أثناء تحميل المنتجات',
                                style: AppTextStyle.s14_w500(
                                    color: colors.textGreyColor),
                              ),
                              SizedBox(height: 16.h),
                              AppTextButton.minCustom(
                                text: 'إعادة المحاولة',
                                bgColor: Colors.transparent,
                                txtColor: colors.primary,
                                onPressed: _controller.retry,
                              ),
                            ],
                          ),
                        );
                      }

                      return RefreshIndicator(
                        color: colors.primary,
                        onRefresh: _controller.refresh,
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: BlocBuilder<AddToCartCubit,
                              GenericState<Map<String, CartButtonState>>>(
                            builder: (_, cartState) => ProductGridWidget(
                              products: s.data.products,
                              hasMore: s.data.hasMore,
                              isLoadingMore: s.isLoadingMore,
                              totalCount: s.data.totalCount,
                              cartStates: cartState.data,
                              onAddToCart: _controller.addToCart,
                              onLoadMore: _controller.loadMore,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _DecorativeCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}
