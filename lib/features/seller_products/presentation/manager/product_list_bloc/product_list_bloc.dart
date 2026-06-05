import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/use_cases/delete_product_use_case.dart';
import 'package:flutter_tdd/features/seller_products/domain/use_cases/get_seller_products_use_case.dart';

@injectable
class ProductListBloc extends BaseBloc<List<SellerProductEntity>> {
  final GetSellerProductsUseCase _getProducts;
  final DeleteProductUseCase _deleteProduct;

  Timer? _searchDebounce;
  String? _cursor;
  bool _hasMore = true;
  ProductStatusFilter _currentFilter = ProductStatusFilter.all;
  String _currentQuery = '';

  ProductListBloc(this._getProducts, this._deleteProduct);

  Future<void> loadProducts({
    ProductStatusFilter filter = ProductStatusFilter.all,
    bool refresh = false,
  }) async {
    _currentFilter = filter;
    if (refresh) {
      _cursor = null;
      _hasMore = true;
    }
    if (!_hasMore && !refresh) return;
    loadingState();
    final result = await _getProducts(
      filter: _currentFilter,
      cursor: _cursor,
      query: _currentQuery.isEmpty ? null : _currentQuery,
    );
    result.when(
      isSuccess: (page) {
        if (page == null) return;
        final existing = (refresh ? <SellerProductEntity>[] : data) ?? [];
        final merged = [...existing, ...page.products];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        successState(merged);
      },
      isError: (error) => failedState(
        error,
        () => loadProducts(filter: _currentFilter, refresh: refresh),
      ),
    );
  }

  void searchProducts(String query) {
    _searchDebounce?.cancel();
    _currentQuery = query;
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      loadProducts(filter: _currentFilter, refresh: true);
    });
  }

  Future<void> deleteProduct(String id) async {
    final result = await _deleteProduct(id);
    result.when(
      isSuccess: (_) {
        final updated = (data ?? []).where((p) => p.id != id).toList();
        successState(updated);
        AppSnackBar.showSuccessSnackBar('تم حذف المنتج بنجاح');
      },
      isError: (error) => AppSnackBar.showErrorSnackBar(error: error),
    );
  }

  void addProductLocally(SellerProductEntity product) {
    successState([product, ...(data ?? [])]);
  }

  void updateProductLocally(SellerProductEntity product) {
    final updated =
        (data ?? []).map((p) => p.id == product.id ? product : p).toList();
    successState(updated);
  }

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    return super.close();
  }
}
