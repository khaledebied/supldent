import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

@injectable
class EditProductUseCase {
  final SellerProductsRepository _repository;

  EditProductUseCase(this._repository);

  Future<MyResult<SellerProductEntity>> call(SellerProductEntity product) {
    return _repository.editProduct(product);
  }
}
