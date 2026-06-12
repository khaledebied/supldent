class ProductEntity {
  final String id;
  final String title;
  final double price;
  final double? originalPrice;
  final String? imageUrl;
  final String sellerName;
  final double rating;
  final int ratingCount;
  final bool isFavorite;
  final int stockQty;
  final String categoryId;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.price,
    this.originalPrice,
    this.imageUrl,
    required this.sellerName,
    required this.rating,
    required this.ratingCount,
    required this.isFavorite,
    required this.stockQty,
    required this.categoryId,
  });

  bool get hasDiscount =>
      originalPrice != null && originalPrice! > price;

  double get discountPercent =>
      hasDiscount ? ((originalPrice! - price) / originalPrice! * 100).roundToDouble() : 0;

  ProductEntity copyWith({bool? isFavorite}) => ProductEntity(
        id: id,
        title: title,
        price: price,
        originalPrice: originalPrice,
        imageUrl: imageUrl,
        sellerName: sellerName,
        rating: rating,
        ratingCount: ratingCount,
        isFavorite: isFavorite ?? this.isFavorite,
        stockQty: stockQty,
        categoryId: categoryId,
      );
}
