import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'seller_product_model.g.dart';

@JsonSerializable()
class SellerProductModel extends SellerProductEntity {
  const SellerProductModel({
    required super.id,
    required super.sellerId,
    required super.title,
    super.description,
    required super.categoryId,
    super.brand,
    super.sku,
    required super.price,
    super.originalPrice,
    required super.stockQty,
    required super.lowStockThreshold,
    required super.images,
    required super.status,
    super.weight,
    super.dimensions,
    required super.createdAt,
  });

  factory SellerProductModel.fromJson(Map<String, dynamic> json) =>
      _$SellerProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$SellerProductModelToJson(this);

  factory SellerProductModel.fromEntity(SellerProductEntity entity) {
    return SellerProductModel(
      id: entity.id,
      sellerId: entity.sellerId,
      title: entity.title,
      description: entity.description,
      categoryId: entity.categoryId,
      brand: entity.brand,
      sku: entity.sku,
      price: entity.price,
      originalPrice: entity.originalPrice,
      stockQty: entity.stockQty,
      lowStockThreshold: entity.lowStockThreshold,
      images: entity.images,
      status: entity.status,
      weight: entity.weight,
      dimensions: entity.dimensions,
      createdAt: entity.createdAt,
    );
  }

}
