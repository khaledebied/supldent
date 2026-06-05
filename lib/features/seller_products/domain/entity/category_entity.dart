class CategoryEntity {
  final String id;
  final String name;
  final String? parentId;
  final List<CategoryEntity> children;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.parentId,
    this.children = const [],
  });
}
