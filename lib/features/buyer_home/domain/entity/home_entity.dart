import 'banner_entity.dart';
import 'category_entity.dart';
import 'product_entity.dart';

class HomeEntity {
  final List<BannerEntity> banners;
  final List<CategoryEntity> categories;
  final List<ProductEntity> dealsProducts;
  final List<ProductEntity> latestProducts;
  final DateTime? dealsEndTime;

  const HomeEntity({
    required this.banners,
    required this.categories,
    required this.dealsProducts,
    required this.latestProducts,
    this.dealsEndTime,
  });

  bool get hasActiveDeals =>
      dealsProducts.isNotEmpty && dealsEndTime != null;
}
