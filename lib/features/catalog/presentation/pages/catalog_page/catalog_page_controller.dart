part of 'catalog_page_widgets_imports.dart';

class CatalogPageController {
  late final CatalogBloc catalogBloc;
  late final FilterCubit filterCubit;
  late final SortCubit sortCubit;
  late final AddToCartCubit cartCubit;

  CatalogParamsEntity _params = const CatalogParamsEntity();
  bool _isLoadingMore = false;

  void init({String? categoryId}) {
    catalogBloc = CatalogBloc();
    filterCubit = FilterCubit();
    sortCubit = SortCubit();
    cartCubit = AddToCartCubit();
    _params = CatalogParamsEntity(categoryId: categoryId);
    _loadProducts(_params);
  }

  Future<void> _loadProducts(CatalogParamsEntity params) async {
    _params = params.copyWith(cursor: null);
    catalogBloc.onUpdateData(CatalogState.loading);
    final result = await getIt<GetProductsUseCase>()(_params);
    result.when(
      isSuccess: (page) => catalogBloc.onUpdateData(
        CatalogState(data: page ?? ProductsPageEntity.empty),
      ),
      isError: (_) => catalogBloc.onUpdateData(CatalogState.error),
    );
  }

  Future<void> loadMore() async {
    if (_isLoadingMore) return;
    final current = catalogBloc.state.data;
    if (!current.data.hasMore) return;

    _isLoadingMore = true;
    catalogBloc.onUpdateData(current.copyWith(isLoadingMore: true));

    final result = await getIt<GetProductsUseCase>()(
      _params.copyWith(cursor: current.data.cursor),
    );
    _isLoadingMore = false;

    result.when(
      isSuccess: (next) => catalogBloc.onUpdateData(
        catalogBloc.state.data.copyWith(
          isLoadingMore: false,
          data: catalogBloc.state.data.data
              .appendPage(next ?? ProductsPageEntity.empty),
        ),
      ),
      isError: (_) => catalogBloc.onUpdateData(
        catalogBloc.state.data.copyWith(isLoadingMore: false),
      ),
    );
  }

  Future<void> refresh() => _loadProducts(_params);

  void retry() => _loadProducts(_params);

  void showSort(BuildContext context) {
    SortBottomSheet.show(
      context,
      selected: sortCubit.state.data,
      onSelect: (sort) {
        sortCubit.onUpdateData(sort);
        _loadProducts(_params.copyWith(sort: sort));
      },
    );
  }

  void showFilter(BuildContext context) {
    FilterBottomSheet.show(
      context,
      initialFilter: filterCubit.state.data,
      onApply: (filter) {
        filterCubit.onUpdateData(filter);
        _loadProducts(_params.copyWith(filter: filter));
      },
    );
  }

  void clearFilters() {
    filterCubit.onUpdateData(FilterEntity.empty);
    _loadProducts(_params.copyWith(filter: FilterEntity.empty));
  }

  Future<void> addToCart(String productId) async {
    final current = Map<String, CartButtonState>.from(cartCubit.state.data);
    current[productId] = CartButtonState.loading;
    cartCubit.onUpdateData(current);

    final result =
        await getIt<AddToCartUseCase>()(AddToCartParams(productId: productId));

    final updated = Map<String, CartButtonState>.from(cartCubit.state.data);
    if (result.isSuccess) {
      updated[productId] = CartButtonState.added;
      cartCubit.onUpdateData(updated);
      await Future<void>.delayed(const Duration(seconds: 2));
      final reset = Map<String, CartButtonState>.from(cartCubit.state.data);
      reset[productId] = CartButtonState.idle;
      cartCubit.onUpdateData(reset);
    } else {
      updated[productId] = CartButtonState.idle;
      cartCubit.onUpdateData(updated);
    }
  }

  void dispose() {
    catalogBloc.close();
    filterCubit.close();
    sortCubit.close();
    cartCubit.close();
  }
}
