import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/usecases/use_case.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/repositories/catalog_repository.dart';

class SearchParams {
  final String query;
  final String? cursor;
  SearchParams({required this.query, this.cursor});
}

@injectable
class SearchProductsUseCase
    extends UseCase<MyResult<ProductsPageEntity>, SearchParams> {
  final CatalogRepository _repository;

  SearchProductsUseCase(this._repository);

  @override
  Future<MyResult<ProductsPageEntity>> call(SearchParams params) =>
      _repository.searchProducts(params.query, params.cursor);
}
