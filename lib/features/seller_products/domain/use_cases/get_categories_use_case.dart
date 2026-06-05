import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/category_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

@injectable
class GetCategoriesUseCase {
  final SellerProductsRepository _repository;

  GetCategoriesUseCase(this._repository);

  Future<MyResult<List<CategoryEntity>>> call() {
    return _repository.getCategories();
  }
}
