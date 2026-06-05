class InventoryItemEntity {
  final String productId;
  final String productName;
  final String sku;
  final String? imageUrl;
  final int currentStock;
  final int threshold;

  const InventoryItemEntity({
    required this.productId,
    required this.productName,
    required this.sku,
    this.imageUrl,
    required this.currentStock,
    required this.threshold,
  });

  InventoryItemEntity copyWith({int? currentStock}) {
    return InventoryItemEntity(
      productId: productId,
      productName: productName,
      sku: sku,
      imageUrl: imageUrl,
      currentStock: currentStock ?? this.currentStock,
      threshold: threshold,
    );
  }
}
