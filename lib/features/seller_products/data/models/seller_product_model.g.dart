// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seller_product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellerProductModel _$SellerProductModelFromJson(Map<String, dynamic> json) =>
    SellerProductModel(
      id: json['id'] as String,
      sellerId: json['sellerId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      categoryId: json['categoryId'] as String,
      brand: json['brand'] as String?,
      sku: json['sku'] as String?,
      price: (json['price'] as num).toDouble(),
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      stockQty: (json['stockQty'] as num).toInt(),
      lowStockThreshold: (json['lowStockThreshold'] as num).toInt(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      status: $enumDecode(_$ProductStatusEnumMap, json['status']),
      weight: (json['weight'] as num?)?.toDouble(),
      dimensions: json['dimensions'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$SellerProductModelToJson(SellerProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sellerId': instance.sellerId,
      'title': instance.title,
      'description': instance.description,
      'categoryId': instance.categoryId,
      'brand': instance.brand,
      'sku': instance.sku,
      'price': instance.price,
      'originalPrice': instance.originalPrice,
      'stockQty': instance.stockQty,
      'lowStockThreshold': instance.lowStockThreshold,
      'images': instance.images,
      'status': _$ProductStatusEnumMap[instance.status]!,
      'weight': instance.weight,
      'dimensions': instance.dimensions,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$ProductStatusEnumMap = {
  ProductStatus.published: 'published',
  ProductStatus.draft: 'draft',
  ProductStatus.paused: 'paused',
};
