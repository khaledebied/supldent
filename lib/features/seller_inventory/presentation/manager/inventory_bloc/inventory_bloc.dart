import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/enums/inventory_filter.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/inventory_item_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/use_cases/bulk_update_stock_use_case.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/use_cases/get_inventory_use_case.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/use_cases/update_stock_use_case.dart';

@injectable
class InventoryBloc extends BaseBloc<List<InventoryItemEntity>> {
  final GetInventoryUseCase _getInventory;
  final UpdateStockUseCase _updateStock;
  final BulkUpdateStockUseCase _bulkUpdateStock;

  Timer? _searchDebounce;
  InventoryFilter _currentFilter = InventoryFilter.all;
  String _currentQuery = '';

  InventoryBloc(this._getInventory, this._updateStock, this._bulkUpdateStock);

  Future<void> loadInventory({
    InventoryFilter filter = InventoryFilter.all,
  }) async {
    _currentFilter = filter;
    loadingState();
    final result = await _getInventory(
      filter: _currentFilter,
      query: _currentQuery.isEmpty ? null : _currentQuery,
    );
    result.when(
      isSuccess: (items) => successState(items),
      isError: (error) => failedState(
        error,
        () => loadInventory(filter: _currentFilter),
      ),
    );
  }

  void searchInventory(String query) {
    _searchDebounce?.cancel();
    _currentQuery = query;
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      loadInventory(filter: _currentFilter);
    });
  }

  Future<void> updateStock(String productId, int quantity) async {
    final result = await _updateStock(productId, quantity);
    result.when(
      isSuccess: (updated) {
        if (updated == null) return;
        final items = (data ?? [])
            .map((i) => i.productId == productId ? updated : i)
            .toList();
        successState(items);
        AppSnackBar.showSuccessSnackBar('تم حفظ الكمية بنجاح');
      },
      isError: (error) => AppSnackBar.showErrorSnackBar(error: error),
    );
  }

  Future<bool> bulkUpdateStock(Map<String, int> updates) async {
    final result = await _bulkUpdateStock(updates);
    return result.when(
      isSuccess: (r) {
        AppSnackBar.showSuccessSnackBar(
          'تم تحديث ${r?.updatedCount ?? updates.length} منتج بنجاح',
        );
        loadInventory(filter: _currentFilter);
        return true;
      },
      isError: (error) {
        AppSnackBar.showErrorSnackBar(error: error);
        return false;
      },
    );
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
