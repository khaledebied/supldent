import 'dart:io';

import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/bulk_import_result_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/category_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';

abstract class SellerProductsRemoteDataSource {
  Future<MyResult<ProductsPageEntity>> getProducts({
    required ProductStatusFilter filter,
    String? cursor,
    String? query,
  });

  Future<MyResult<SellerProductEntity>> addProduct(SellerProductEntity product);

  Future<MyResult<SellerProductEntity>> editProduct(SellerProductEntity product);

  Future<MyResult<void>> deleteProduct(String id);

  Future<MyResult<BulkImportResultEntity>> bulkImport(File file);

  Future<MyResult<List<CategoryEntity>>> getCategories();

  Future<MyResult<String>> uploadProductImage(File image);
}
