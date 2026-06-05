class OrderItemEntity {
  final String id;
  final String productName;
  final String? productImage;
  final String? productSku;
  final int quantity;
  final double unitPrice;

  const OrderItemEntity({
    required this.id,
    required this.productName,
    this.productImage,
    this.productSku,
    required this.quantity,
    required this.unitPrice,
  });

  double get lineTotal => quantity * unitPrice;
}
