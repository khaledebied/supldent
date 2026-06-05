import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

@injectable
class DeleteProductUseCase {
  final SellerProductsRepository _repository;

  DeleteProductUseCase(this._repository);

  Future<MyResult<void>> call(String id) {
    return _repository.deleteProduct(id);
  }
}
