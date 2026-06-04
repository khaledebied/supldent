import 'package:flutter_tdd/features/seller_dashboard/domain/entity/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.currentStock,
    required super.minStock,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      currentStock: json['current_stock'] as int? ?? 0,
      minStock: json['min_stock'] as int? ?? 0,
    );
  }
}
