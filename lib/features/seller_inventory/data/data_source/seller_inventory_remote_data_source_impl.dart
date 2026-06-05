import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/inventory_filter.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_inventory/data/data_source/seller_inventory_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/bulk_update_result_entity.dart';
import 'package:flutter_tdd/features/seller_inventory/domain/entity/inventory_item_entity.dart';

@Injectable(as: SellerInventoryRemoteDataSource)
class SellerInventoryRemoteDataSourceImpl
    implements SellerInventoryRemoteDataSource {
  static final List<InventoryItemEntity> _mockItems = [
    const InventoryItemEntity(
      productId: 'inv1',
      productName: 'فرشاة أسنان طبية ناعمة',
      sku: 'SKU-001',
      currentStock: 45,
      threshold: 10,
    ),
    const InventoryItemEntity(
      productId: 'inv2',
      productName: 'معجون تبييض الأسنان 100مل',
      sku: 'SKU-002',
      currentStock: 3,
      threshold: 10,
    ),
    const InventoryItemEntity(
      productId: 'inv3',
      productName: 'خيط تنظيف الأسنان',
      sku: 'SKU-003',
      currentStock: 0,
      threshold: 15,
    ),
    const InventoryItemEntity(
      productId: 'inv4',
      productName: 'غسول الفم بالنعناع',
      sku: 'SKU-004',
      currentStock: 28,
      threshold: 10,
    ),
    const InventoryItemEntity(
      productId: 'inv5',
      productName: 'أدوات تقويم الأسنان',
      sku: 'SKU-005',
      currentStock: 7,
      threshold: 10,
    ),
    const InventoryItemEntity(
      productId: 'inv6',
      productName: 'كريم مخدر للأسنان',
      sku: 'SKU-006',
      currentStock: 0,
      threshold: 5,
    ),
    const InventoryItemEntity(
      productId: 'inv7',
      productName: 'مبيضات أسنان احترافية',
      sku: 'SKU-007',
      currentStock: 15,
      threshold: 10,
    ),
    const InventoryItemEntity(
      productId: 'inv8',
      productName: 'فرشاة كهربائية دوارة',
      sku: 'SKU-008',
      currentStock: 5,
      threshold: 8,
    ),
    const InventoryItemEntity(
      productId: 'inv9',
      productName: 'مضمضة فلورايد للأطفال',
      sku: 'SKU-009',
      currentStock: 60,
      threshold: 20,
    ),
    const InventoryItemEntity(
      productId: 'inv10',
      productName: 'حامل فرشاة الأسنان',
      sku: 'SKU-010',
      currentStock: 22,
      threshold: 10,
    ),
  ];

  final Map<String, int> _stockOverrides = {};

  List<InventoryItemEntity> get _currentItems => _mockItems
      .map((item) => _stockOverrides.containsKey(item.productId)
          ? item.copyWith(currentStock: _stockOverrides[item.productId])
          : item)
      .toList();

  @override
  Future<MyResult<List<InventoryItemEntity>>> getInventory({
    InventoryFilter filter = InventoryFilter.all,
    String? query,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    var items = _currentItems;
    if (query != null && query.isNotEmpty) {
      items = items
          .where((i) =>
              i.productName.contains(query) || i.sku.contains(query))
          .toList();
    }
    switch (filter) {
      case InventoryFilter.all:
        break;
      case InventoryFilter.lowStock:
        items = items
            .where((i) => i.currentStock > 0 && i.currentStock < i.threshold)
            .toList();
      case InventoryFilter.outOfStock:
        items = items.where((i) => i.currentStock == 0).toList();
    }
    return MyResult.isSuccess(items);
  }

  @override
  Future<MyResult<InventoryItemEntity>> updateStock(
    String productId,
    int quantity,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    _stockOverrides[productId] = quantity;
    final item = _currentItems.firstWhere((i) => i.productId == productId);
    return MyResult.isSuccess(item);
  }

  @override
  Future<MyResult<BulkUpdateResultEntity>> bulkUpdateStock(
    Map<String, int> updates,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    _stockOverrides.addAll(updates);
    return MyResult.isSuccess(
      BulkUpdateResultEntity(
        updatedCount: updates.length,
        failedCount: 0,
      ),
    );
  }
}
