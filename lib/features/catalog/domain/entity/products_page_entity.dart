import 'package:flutter_tdd/features/buyer_home/domain/entity/product_entity.dart';

class ProductsPageEntity {
  final List<ProductEntity> products;
  final String? cursor;
  final bool hasMore;
  final int totalCount;

  const ProductsPageEntity({
    required this.products,
    this.cursor,
    required this.hasMore,
    required this.totalCount,
  });

  static const ProductsPageEntity empty = ProductsPageEntity(
    products: [],
    hasMore: false,
    totalCount: 0,
  );

  ProductsPageEntity appendPage(ProductsPageEntity next) => ProductsPageEntity(
        products: [...products, ...next.products],
        cursor: next.cursor,
        hasMore: next.hasMore,
        totalCount: next.totalCount,
      );
}
