import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/bulk_import_result_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

@injectable
class BulkImportUseCase {
  final SellerProductsRepository _repository;

  BulkImportUseCase(this._repository);

  Future<MyResult<BulkImportResultEntity>> call(File file) {
    return _repository.bulkImport(file);
  }
}
