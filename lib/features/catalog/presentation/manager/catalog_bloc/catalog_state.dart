import 'package:flutter_tdd/features/catalog/domain/entity/products_page_entity.dart';

class CatalogState {
  final bool isLoading;
  final bool isLoadingMore;
  final ProductsPageEntity data;
  final bool hasError;

  const CatalogState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.data = ProductsPageEntity.empty,
    this.hasError = false,
  });

  static const CatalogState loading = CatalogState(isLoading: true);
  static const CatalogState error = CatalogState(hasError: true);

  CatalogState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    ProductsPageEntity? data,
    bool? hasError,
  }) =>
      CatalogState(
        isLoading: isLoading ?? this.isLoading,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        data: data ?? this.data,
        hasError: hasError ?? this.hasError,
      );
}
