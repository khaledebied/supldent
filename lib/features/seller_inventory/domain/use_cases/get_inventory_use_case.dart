import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/inventory_filter.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/inventory_item_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/repositories/seller_inventory_repository.dart';

@injectable
class GetInventoryUseCase {
  final SellerInventoryRepository _repository;

  GetInventoryUseCase(this._repository);

  Future<MyResult<List<InventoryItemEntity>>> call({
    InventoryFilter filter = InventoryFilter.all,
    String? query,
  }) {
    return _repository.getInventory(filter: filter, query: query);
  }
}
