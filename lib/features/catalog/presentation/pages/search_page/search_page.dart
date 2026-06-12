part of 'search_page_imports.dart';

@RoutePage()
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final SearchPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SearchPageController();
    _controller.init();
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
        BlocProvider.value(value: _controller.searchBloc),
        BlocProvider.value(value: _controller.historyCubit),
        BlocProvider.value(value: _controller.cartCubit),
      ],
      child: Scaffold(
        backgroundColor: colors.background,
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
                      colors.primary.withValues(alpha: 0.06),
                      colors.background,
                    ],
                    stops: const [0.0, 0.35],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -60.r,
              right: -60.r,
              child: Container(
                width: 180.r,
                height: 180.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.primary.withValues(alpha: 0.05),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  // Search header
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 12.h),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => context.router.maybePop(),
                          child: Container(
                            width: 38.r,
                            height: 38.r,
                            decoration: BoxDecoration(
                              color: colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: colors.primary
                                      .withValues(alpha: 0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(Icons.arrow_back_ios_rounded,
                                size: 16.r, color: colors.textColor),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: _SearchBarWidget(
                            textController: _controller.textController,
                            focusNode: _controller.focusNode,
                            hintText: 'ابحث عن منتجات...',
                            onClear: _controller.clearSearch,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Content area
                  Expanded(
                    child: BlocBuilder<SearchBloc, GenericState<SearchState>>(
                      builder: (_, state) {
                        final s = state.data;

                        if (s.isLoading) {
                          return const SingleChildScrollView(
                            child: CatalogShimmerWidget(),
                          );
                        }

                        if (s.result.isIdle) {
                          return SingleChildScrollView(
                            child: BlocBuilder<SearchHistoryCubit,
                                GenericState<List<String>>>(
                              builder: (_, historyState) =>
                                  _SearchHistoryWidget(
                                history: historyState.data,
                                onTap: _controller.executeSearch,
                                onRemove: _controller.removeHistoryItem,
                                onClearAll: _controller.clearHistory,
                              ),
                            ),
                          );
                        }

                        if (s.result.isSuggesting) {
                          return SingleChildScrollView(
                            child: _SearchSuggestionsWidget(
                              suggestions: s.result.suggestions,
                              query: s.result.query,
                              onTap: _controller.executeSearch,
                            ),
                          );
                        }

                        return SingleChildScrollView(
                          child: BlocBuilder<AddToCartCubit,
                              GenericState<Map<String, CartButtonState>>>(
                            builder: (_, cartState) => _SearchResultsWidget(
                              page: s.result.productsPage ??
                                  ProductsPageEntity.empty,
                              cartStates: cartState.data,
                              onAddToCart: _controller.addToCart,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
