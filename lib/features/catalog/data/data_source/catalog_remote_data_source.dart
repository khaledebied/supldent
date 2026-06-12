import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/catalog_params_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/products_page_entity.dart';

abstract class CatalogRemoteDataSource {
  Future<MyResult<ProductsPageEntity>> getProducts(CatalogParamsEntity params);
  Future<MyResult<ProductsPageEntity>> searchProducts(
      String query, String? cursor);
  Future<MyResult<List<String>>> getSuggestions(String query);
}
