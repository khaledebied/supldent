import 'package:flutter_tdd/core/enums/inventory_filter.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/bulk_update_result_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/inventory_item_entity.dart';

abstract class SellerInventoryRemoteDataSource {
  Future<MyResult<List<InventoryItemEntity>>> getInventory({
    InventoryFilter filter,
    String? query,
  });

  Future<MyResult<InventoryItemEntity>> updateStock(
    String productId,
    int quantity,
  );

  Future<MyResult<BulkUpdateResultEntity>> bulkUpdateStock(
    Map<String, int> updates,
  );
}
