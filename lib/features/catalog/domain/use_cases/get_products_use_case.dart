import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/catalog_params_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/repositories/catalog_repository.dart';

@injectable
class GetProductsUseCase
    extends UseCase<MyResult<ProductsPageEntity>, CatalogParamsEntity> {
  final CatalogRepository _repository;

  GetProductsUseCase(this._repository);

  @override
  Future<MyResult<ProductsPageEntity>> call(CatalogParamsEntity params) =>
      _repository.getProducts(params);
}
