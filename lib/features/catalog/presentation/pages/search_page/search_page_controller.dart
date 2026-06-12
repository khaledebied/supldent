part of 'search_page_imports.dart';

class SearchPageController {
  late final SearchBloc searchBloc;
  late final SearchHistoryCubit historyCubit;
  late final AddToCartCubit cartCubit;

  final TextEditingController textController = TextEditingController();
  final FocusNode focusNode = FocusNode();
  Timer? _debounce;

  static const _historyKey = 'catalog_search_history';
  static const _maxHistory = 10;

  void init() {
    searchBloc = SearchBloc();
    historyCubit = SearchHistoryCubit();
    cartCubit = AddToCartCubit();
    _loadHistory();
    focusNode.requestFocus();
    textController.addListener(_onTextChanged);
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final history = prefs.getStringList(_historyKey) ?? [];
    historyCubit.onUpdateData(history);
  }

  void _onTextChanged() {
    final query = textController.text.trim();
    if (query.isEmpty) {
      _debounce?.cancel();
      searchBloc.onUpdateData(SearchState.initial);
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _suggest(query));
  }

  Future<void> _suggest(String query) async {
    searchBloc.onUpdateData(
      SearchState(
        result: SearchResultEntity(
          status: SearchStatus.suggesting,
          query: query,
        ),
      ),
    );
    final result = await getIt<GetSuggestionsUseCase>()(query);
    result.when(
      isSuccess: (suggestions) => searchBloc.onUpdateData(
        SearchState(
          result: SearchResultEntity(
            status: SearchStatus.suggesting,
            query: query,
            suggestions: suggestions ?? [],
          ),
        ),
      ),
      isError: (_) {},
    );
  }

  Future<void> executeSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _debounce?.cancel();

    textController.text = trimmed;
    textController.selection =
        TextSelection.collapsed(offset: trimmed.length);
    focusNode.unfocus();

    searchBloc.onUpdateData(const SearchState(isLoading: true));
    await _saveHistory(trimmed);

    final result = await getIt<SearchProductsUseCase>()(
      SearchParams(query: trimmed),
    );
    result.when(
      isSuccess: (page) {
        final p = page ?? ProductsPageEntity.empty;
        searchBloc.onUpdateData(
          SearchState(
            result: SearchResultEntity(
              status:
                  p.products.isEmpty ? SearchStatus.empty : SearchStatus.results,
              query: trimmed,
              productsPage: p,
            ),
          ),
        );
      },
      isError: (_) => searchBloc.onUpdateData(SearchState.initial),
    );
  }

  Future<void> _saveHistory(String query) async {
    final history = List<String>.from(historyCubit.state.data)
      ..remove(query)
      ..insert(0, query);
    if (history.length > _maxHistory) history.removeLast();
    historyCubit.onUpdateData(history);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_historyKey, history);
  }

  void clearSearch() {
    _debounce?.cancel();
    textController.clear();
    searchBloc.onUpdateData(SearchState.initial);
    focusNode.requestFocus();
  }

  Future<void> removeHistoryItem(String query) async {
    final history = List<String>.from(historyCubit.state.data)..remove(query);
    historyCubit.onUpdateData(history);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_historyKey, history);
  }

  Future<void> clearHistory() async {
    historyCubit.onUpdateData([]);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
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
    _debounce?.cancel();
    textController.removeListener(_onTextChanged);
    textController.dispose();
    focusNode.dispose();
    searchBloc.close();
    historyCubit.close();
    cartCubit.close();
  }
}
