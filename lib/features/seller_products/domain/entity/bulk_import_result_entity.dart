class BulkImportResultEntity {
  final int successCount;
  final int errorCount;
  final List<String> errors;

  const BulkImportResultEntity({
    required this.successCount,
    required this.errorCount,
    required this.errors,
  });
}
