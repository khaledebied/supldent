import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/bulk_update_result_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/repositories/seller_inventory_repository.dart';

@injectable
class BulkUpdateStockUseCase {
  final SellerInventoryRepository _repository;

  BulkUpdateStockUseCase(this._repository);

  Future<MyResult<BulkUpdateResultEntity>> call(Map<String, int> updates) {
    return _repository.bulkUpdateStock(updates);
  }
}
