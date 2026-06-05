import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/inventory_item_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/repositories/seller_inventory_repository.dart';

@injectable
class UpdateStockUseCase {
  final SellerInventoryRepository _repository;

  UpdateStockUseCase(this._repository);

  Future<MyResult<InventoryItemEntity>> call(String productId, int quantity) {
    return _repository.updateStock(productId, quantity);
  }
}
