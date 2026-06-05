import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/data/data_source/seller_products_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_products/data/models/category_model.dart';
import 'package:flutter_tdd/features/seller_products/data/models/seller_product_model.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/bulk_import_result_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/category_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/products_page_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';

@Injectable(as: SellerProductsRemoteDataSource)
class SellerProductsRemoteDataSourceImpl
    implements SellerProductsRemoteDataSource {
  static final List<SellerProductModel> _mockProducts = [
    SellerProductModel(
      id: 'p1',
      sellerId: 's1',
      title: 'فرشاة أسنان كهربائية احترافية',
      description: 'فرشاة أسنان كهربائية بتقنية الصوت للتنظيف العميق',
      categoryId: 'cat1',
      brand: 'Oral-B',
      sku: 'SKU-001',
      price: 350.0,
      originalPrice: 450.0,
      stockQty: 25,
      lowStockThreshold: 10,
      images: [],
      status: ProductStatus.published,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    SellerProductModel(
      id: 'p2',
      sellerId: 's1',
      title: 'معجون أسنان طبي للتبييض',
      description: 'معجون أسنان يحتوي على فلوريد ومكونات التبييض الطبيعية',
      categoryId: 'cat2',
      brand: 'Colgate',
      sku: 'SKU-002',
      price: 85.0,
      stockQty: 8,
      lowStockThreshold: 10,
      images: [],
      status: ProductStatus.published,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    SellerProductModel(
      id: 'p3',
      sellerId: 's1',
      title: 'خيط أسنان طبي',
      description: 'خيط أسنان مشمع لتنظيف المسافات بين الأسنان',
      categoryId: 'cat2',
      sku: 'SKU-003',
      price: 45.0,
      stockQty: 0,
      lowStockThreshold: 5,
      images: [],
      status: ProductStatus.published,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    SellerProductModel(
      id: 'p4',
      sellerId: 's1',
      title: 'كريم تخدير موضعي',
      categoryId: 'cat3',
      brand: 'EMLA',
      sku: 'SKU-004',
      price: 120.0,
      stockQty: 15,
      lowStockThreshold: 10,
      images: [],
      status: ProductStatus.draft,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    SellerProductModel(
      id: 'p5',
      sellerId: 's1',
      title: 'قوالب طب أسنان سيليكون',
      description: 'قوالب عالية الدقة لأطباء الأسنان',
      categoryId: 'cat4',
      brand: 'Zhermack',
      sku: 'SKU-005',
      price: 280.0,
      stockQty: 3,
      lowStockThreshold: 10,
      images: [],
      status: ProductStatus.published,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  static final List<CategoryModel> _mockCategories = [
    const CategoryModel(
      id: 'cat1',
      name: 'فرش الأسنان',
      children: [
        CategoryModel(id: 'cat1_1', name: 'فرش يدوية', parentId: 'cat1'),
        CategoryModel(id: 'cat1_2', name: 'فرش كهربائية', parentId: 'cat1'),
      ],
    ),
    const CategoryModel(
      id: 'cat2',
      name: 'مستحضرات العناية',
      children: [
        CategoryModel(id: 'cat2_1', name: 'معاجين الأسنان', parentId: 'cat2'),
        CategoryModel(id: 'cat2_2', name: 'خيوط الأسنان', parentId: 'cat2'),
        CategoryModel(id: 'cat2_3', name: 'غسول الفم', parentId: 'cat2'),
      ],
    ),
    const CategoryModel(id: 'cat3', name: 'مخدرات موضعية'),
    const CategoryModel(id: 'cat4', name: 'مواد القوالب'),
    const CategoryModel(id: 'cat5', name: 'أدوات الفحص'),
  ];

  @override
  Future<MyResult<ProductsPageEntity>> getProducts({
    required ProductStatusFilter filter,
    String? cursor,
    String? query,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    var filtered = _mockProducts.where((p) {
      final matchesFilter = switch (filter) {
        ProductStatusFilter.all => true,
        ProductStatusFilter.published => p.status == ProductStatus.published,
        ProductStatusFilter.draft => p.status == ProductStatus.draft,
        ProductStatusFilter.outOfStock => p.stockQty == 0,
      };
      final matchesQuery = query == null ||
          query.isEmpty ||
          p.title.contains(query) ||
          (p.sku?.contains(query) ?? false);
      return matchesFilter && matchesQuery;
    }).toList();

    return MyResult.isSuccess(
      ProductsPageEntity(products: filtered, hasMore: false),
    );
  }

  @override
  Future<MyResult<SellerProductEntity>> addProduct(
      SellerProductEntity product) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final newProduct = SellerProductModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      sellerId: product.sellerId,
      title: product.title,
      description: product.description,
      categoryId: product.categoryId,
      brand: product.brand,
      sku: product.sku ?? DateTime.now().millisecondsSinceEpoch.toString(),
      price: product.price,
      originalPrice: product.originalPrice,
      stockQty: product.stockQty,
      lowStockThreshold: product.lowStockThreshold,
      images: product.images,
      status: product.status,
      weight: product.weight,
      dimensions: product.dimensions,
      createdAt: DateTime.now(),
    );
    _mockProducts.add(newProduct);
    return MyResult.isSuccess(newProduct);
  }

  @override
  Future<MyResult<SellerProductEntity>> editProduct(
      SellerProductEntity product) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final index = _mockProducts.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _mockProducts[index] = SellerProductModel.fromEntity(product);
    }
    return MyResult.isSuccess(product);
  }

  @override
  Future<MyResult<void>> deleteProduct(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    _mockProducts.removeWhere((p) => p.id == id);
    return const MyResult.isSuccess();
  }

  @override
  Future<MyResult<BulkImportResultEntity>> bulkImport(File file) async {
    await Future<void>.delayed(const Duration(seconds: 2));
    return const MyResult.isSuccess(
      BulkImportResultEntity(successCount: 10, errorCount: 0, errors: []),
    );
  }

  @override
  Future<MyResult<List<CategoryEntity>>> getCategories() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return MyResult.isSuccess(_mockCategories);
  }

  @override
  Future<MyResult<String>> uploadProductImage(File image) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    return MyResult.isSuccess(
        'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/400/400');
  }
}
