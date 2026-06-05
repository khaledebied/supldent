import 'package:flutter_tdd/core/enums/product_status.dart';

class SellerProductEntity {
  final String id;
  final String sellerId;
  final String title;
  final String? description;
  final String categoryId;
  final String? brand;
  final String? sku;
  final double price;
  final double? originalPrice;
  final int stockQty;
  final int lowStockThreshold;
  final List<String> images;
  final ProductStatus status;
  final double? weight;
  final String? dimensions;
  final DateTime createdAt;

  const SellerProductEntity({
    required this.id,
    required this.sellerId,
    required this.title,
    this.description,
    required this.categoryId,
    this.brand,
    this.sku,
    required this.price,
    this.originalPrice,
    required this.stockQty,
    required this.lowStockThreshold,
    required this.images,
    required this.status,
    this.weight,
    this.dimensions,
    required this.createdAt,
  });

  SellerProductEntity copyWith({
    String? id,
    String? sellerId,
    String? title,
    String? description,
    String? categoryId,
    String? brand,
    String? sku,
    double? price,
    double? originalPrice,
    int? stockQty,
    int? lowStockThreshold,
    List<String>? images,
    ProductStatus? status,
    double? weight,
    String? dimensions,
    DateTime? createdAt,
  }) {
    return SellerProductEntity(
      id: id ?? this.id,
      sellerId: sellerId ?? this.sellerId,
      title: title ?? this.title,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      brand: brand ?? this.brand,
      sku: sku ?? this.sku,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      stockQty: stockQty ?? this.stockQty,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      images: images ?? this.images,
      status: status ?? this.status,
      weight: weight ?? this.weight,
      dimensions: dimensions ?? this.dimensions,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
