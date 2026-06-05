part of 'seller_inventory_page_imports.dart';

class SellerInventoryPageController {
  late final InventoryBloc bloc;
  final filterCubit = GenericBloc<InventoryFilter>(InventoryFilter.all);
  final allItemsCubit = GenericBloc<List<InventoryItemEntity>>([]);
  final alertThresholdCubit = GenericBloc<double>(10.0);
  final autoHideCubit = GenericBloc<bool>(false);

  void init() {
    bloc = getIt<InventoryBloc>();
    bloc.loadInventory();
    _loadSummaryTotals();
  }

  Future<void> _loadSummaryTotals() async {
    final result = await getIt<GetInventoryUseCase>()(
      filter: InventoryFilter.all,
    );
    result.when(
      isSuccess: (items) => allItemsCubit.onUpdateData(items ?? []),
      isError: (_) {},
    );
  }

  void onFilterChanged(InventoryFilter filter) {
    filterCubit.onUpdateData(filter);
    bloc.loadInventory(filter: filter);
  }

  void onSearch(String query) {
    bloc.searchInventory(query);
  }

  Future<void> onSaveStock(String productId, int quantity) async {
    await bloc.updateStock(productId, quantity);
  }

  Future<bool> onBulkUpdate(Map<String, int> updates) async {
    return bloc.bulkUpdateStock(updates);
  }

  void onThresholdChanged(double value) {
    alertThresholdCubit.onUpdateData(value);
  }

  void onAutoHideToggle(bool value) {
    autoHideCubit.onUpdateData(value);
  }

  void dispose() {
    bloc.close();
    filterCubit.close();
    allItemsCubit.close();
    alertThresholdCubit.close();
    autoHideCubit.close();
  }
}
