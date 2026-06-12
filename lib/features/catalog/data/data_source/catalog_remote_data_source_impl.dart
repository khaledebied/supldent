import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/product_entity.dart';
import 'package:flutter_tdd/features/catalog/data/data_source/catalog_remote_data_source.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/catalog_params_entity.dart';
import 'package:flutter_tdd/features/catalog/domain/entity/products_page_entity.dart';

@Injectable(as: CatalogRemoteDataSource)
class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  static final List<ProductEntity> _allProducts = [
    const ProductEntity(
      id: 'c1', title: 'فرشاة أسنان كهربائية Oral-B Pro 3000',
      price: 270, originalPrice: 450, sellerName: 'مستلزمات دنتال',
      rating: 4.7, ratingCount: 312, isFavorite: false, stockQty: 25, categoryId: 'cat1',
    ),
    const ProductEntity(
      id: 'c2', title: 'معجون Colgate طبي للتبييض 100ml',
      price: 65, originalPrice: 95, sellerName: 'نور للتوريدات',
      rating: 4.5, ratingCount: 189, isFavorite: true, stockQty: 50, categoryId: 'cat2',
    ),
    const ProductEntity(
      id: 'c3', title: 'مجموعة أدوات الكشف الاحترافية',
      price: 185, originalPrice: 280, sellerName: 'الأهرام ميديكال',
      rating: 4.8, ratingCount: 74, isFavorite: false, stockQty: 12, categoryId: 'cat1',
    ),
    const ProductEntity(
      id: 'c4', title: 'خيط أسنان طبي مشمع ٥٠م',
      price: 35, originalPrice: 55, sellerName: 'مستلزمات دنتال',
      rating: 4.3, ratingCount: 445, isFavorite: false, stockQty: 100, categoryId: 'cat2',
    ),
    const ProductEntity(
      id: 'c5', title: 'إبرة تخدير موضعية 27G — ١٠٠ قطعة',
      price: 45, sellerName: 'ميديكل لاين',
      rating: 4.6, ratingCount: 88, isFavorite: false, stockQty: 200, categoryId: 'cat4',
    ),
    const ProductEntity(
      id: 'c6', title: 'راتنج مركب نانو Filtek Z350',
      price: 320, originalPrice: 380, sellerName: 'الأهرام ميديكال',
      rating: 4.9, ratingCount: 56, isFavorite: true, stockQty: 30, categoryId: 'cat3',
    ),
    const ProductEntity(
      id: 'c7', title: 'قفازات لاتكس طبية — ١٠٠ قطعة',
      price: 120, sellerName: 'نور للتوريدات',
      rating: 4.4, ratingCount: 234, isFavorite: false, stockQty: 75, categoryId: 'cat2',
    ),
    const ProductEntity(
      id: 'c8', title: 'مرآة فحص أسنان مضيئة LED',
      price: 95, originalPrice: 130, sellerName: 'مستلزمات دنتال',
      rating: 4.7, ratingCount: 142, isFavorite: false, stockQty: 45, categoryId: 'cat1',
    ),
    const ProductEntity(
      id: 'c9', title: 'محلول تعقيم Cidex OPA 1L',
      price: 210, sellerName: 'ميديكل لاين',
      rating: 4.8, ratingCount: 67, isFavorite: false, stockQty: 20, categoryId: 'cat2',
    ),
    const ProductEntity(
      id: 'c10', title: 'سماعة طبية طب أسنان ديجيتال',
      price: 750, originalPrice: 900, sellerName: 'الأهرام ميديكال',
      rating: 4.5, ratingCount: 29, isFavorite: true, stockQty: 8, categoryId: 'cat1',
    ),
    const ProductEntity(
      id: 'c11', title: 'لاصق طقم أسنان Corega Ultra',
      price: 55, sellerName: 'نور للتوريدات',
      rating: 4.2, ratingCount: 531, isFavorite: false, stockQty: 90, categoryId: 'cat2',
    ),
    const ProductEntity(
      id: 'c12', title: 'جهاز قياس ضغط النبض Pulse',
      price: 480, originalPrice: 600, sellerName: 'ميديكل لاين',
      rating: 4.6, ratingCount: 43, isFavorite: false, stockQty: 15, categoryId: 'cat5',
    ),
  ];

  static final List<String> _suggestions = [
    'فرشاة أسنان', 'معجون أسنان', 'خيط أسنان', 'أدوات طب أسنان',
    'قفازات طبية', 'تعقيم', 'راتنج مركب', 'إبر تخدير', 'مرآة فحص',
  ];

  @override
  Future<MyResult<ProductsPageEntity>> getProducts(
      CatalogParamsEntity params) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    var filtered = List<ProductEntity>.from(_allProducts);

    if (params.categoryId != null) {
      filtered = filtered
          .where((p) => p.categoryId == params.categoryId)
          .toList();
    }
    if (params.filter.inStockOnly) {
      filtered = filtered.where((p) => p.stockQty > 0).toList();
    }
    if (params.filter.priceMin > 0) {
      filtered =
          filtered.where((p) => p.price >= params.filter.priceMin).toList();
    }
    if (params.filter.priceMax < 10000) {
      filtered =
          filtered.where((p) => p.price <= params.filter.priceMax).toList();
    }
    if (params.filter.minRating != null) {
      filtered = filtered
          .where((p) => p.rating >= params.filter.minRating!)
          .toList();
    }

    // Simulate sort
    switch (params.sort.apiValue) {
      case 'price_asc':
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case 'price_desc':
        filtered.sort((a, b) => b.price.compareTo(a.price));
      case 'rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
      default:
        break;
    }

    const pageSize = 20;
    final startIndex = params.cursor != null
        ? int.tryParse(params.cursor!) ?? 0
        : 0;
    final page = filtered.skip(startIndex).take(pageSize).toList();

    return MyResult.isSuccess(ProductsPageEntity(
      products: page,
      cursor: page.length == pageSize
          ? (startIndex + pageSize).toString()
          : null,
      hasMore: page.length == pageSize,
      totalCount: filtered.length,
    ));
  }

  @override
  Future<MyResult<ProductsPageEntity>> searchProducts(
      String query, String? cursor) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final q = query.toLowerCase();
    final results = _allProducts
        .where((p) => p.title.toLowerCase().contains(q) ||
            p.sellerName.toLowerCase().contains(q))
        .toList();

    return MyResult.isSuccess(ProductsPageEntity(
      products: results,
      hasMore: false,
      totalCount: results.length,
    ));
  }

  @override
  Future<MyResult<List<String>>> getSuggestions(String query) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final q = query.toLowerCase();
    final matched = _suggestions
        .where((s) => s.contains(q))
        .take(5)
        .toList();
    return MyResult.isSuccess(matched);
  }
}
