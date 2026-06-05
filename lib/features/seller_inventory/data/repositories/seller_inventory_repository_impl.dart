import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/inventory_filter.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_inventory/data/data_source/seller_inventory_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/bulk_update_result_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/inventory_item_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/repositories/seller_inventory_repository.dart';

@Injectable(as: SellerInventoryRepository)
class SellerInventoryRepositoryImpl implements SellerInventoryRepository {
  final SellerInventoryRemoteDataSource _dataSource;

  SellerInventoryRepositoryImpl(this._dataSource);

  @override
  Future<MyResult<List<InventoryItemEntity>>> getInventory({
    InventoryFilter filter = InventoryFilter.all,
    String? query,
  }) {
    return _dataSource.getInventory(filter: filter, query: query);
  }

  @override
  Future<MyResult<InventoryItemEntity>> updateStock(
    String productId,
    int quantity,
  ) {
    return _dataSource.updateStock(productId, quantity);
  }

  @override
  Future<MyResult<BulkUpdateResultEntity>> bulkUpdateStock(
    Map<String, int> updates,
  ) {
    return _dataSource.bulkUpdateStock(updates);
  }
}
