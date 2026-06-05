class BulkUpdateResultEntity {
  final int updatedCount;
  final int failedCount;

  const BulkUpdateResultEntity({
    required this.updatedCount,
    required this.failedCount,
  });
}
