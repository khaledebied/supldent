import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/data/data_source/seller_products_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/bulk_import_result_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/category_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

@Injectable(as: SellerProductsRepository)
class SellerProductsRepositoryImpl implements SellerProductsRepository {
  final SellerProductsRemoteDataSource _dataSource;

  SellerProductsRepositoryImpl(this._dataSource);

  @override
  Future<MyResult<ProductsPageEntity>> getProducts({
    required ProductStatusFilter filter,
    String? cursor,
    String? query,
  }) {
    return _dataSource.getProducts(filter: filter, cursor: cursor, query: query);
  }

  @override
  Future<MyResult<SellerProductEntity>> addProduct(SellerProductEntity product) {
    return _dataSource.addProduct(product);
  }

  @override
  Future<MyResult<SellerProductEntity>> editProduct(SellerProductEntity product) {
    return _dataSource.editProduct(product);
  }

  @override
  Future<MyResult<void>> deleteProduct(String id) {
    return _dataSource.deleteProduct(id);
  }

  @override
  Future<MyResult<BulkImportResultEntity>> bulkImport(File file) {
    return _dataSource.bulkImport(file);
  }

  @override
  Future<MyResult<List<CategoryEntity>>> getCategories() {
    return _dataSource.getCategories();
  }

  @override
  Future<MyResult<String>> uploadProductImage(File image) {
    return _dataSource.uploadProductImage(image);
  }
}
