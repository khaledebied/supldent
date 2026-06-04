class ProductEntity {
  final String id;
  final String name;
  final int currentStock;
  final int minStock;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.currentStock,
    required this.minStock,
  });
}
