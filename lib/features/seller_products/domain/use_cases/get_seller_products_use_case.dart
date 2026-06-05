import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

@injectable
class GetSellerProductsUseCase {
  final SellerProductsRepository _repository;

  GetSellerProductsUseCase(this._repository);

  Future<MyResult<ProductsPageEntity>> call({
    required ProductStatusFilter filter,
    String? cursor,
    String? query,
  }) {
    return _repository.getProducts(filter: filter, cursor: cursor, query: query);
  }
}
