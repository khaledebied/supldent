import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';

class ProductsPageEntity {
  final List<SellerProductEntity> products;
  final String? nextCursor;
  final bool hasMore;

  const ProductsPageEntity({
    required this.products,
    this.nextCursor,
    required this.hasMore,
  });
}
