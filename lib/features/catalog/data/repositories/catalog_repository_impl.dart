import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/catalog/data/data_source/catalog_remote_data_source.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/catalog_params_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/repositories/catalog_repository.dart';

@Injectable(as: CatalogRepository)
class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource _dataSource;

  CatalogRepositoryImpl(this._dataSource);

  @override
  Future<MyResult<ProductsPageEntity>> getProducts(
          CatalogParamsEntity params) =>
      _dataSource.getProducts(params);

  @override
  Future<MyResult<ProductsPageEntity>> searchProducts(
          String query, String? cursor) =>
      _dataSource.searchProducts(query, cursor);

  @override
  Future<MyResult<List<String>>> getSuggestions(String query) =>
      _dataSource.getSuggestions(query);
}
