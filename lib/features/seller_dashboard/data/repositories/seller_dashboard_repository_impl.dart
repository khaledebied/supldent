import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/data_source/seller_dashboard_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/repositories/seller_dashboard_repository.dart';

@Injectable(as: SellerDashboardRepository)
class SellerDashboardRepositoryImpl implements SellerDashboardRepository {
  final SellerDashboardRemoteDataSource _dataSource;

  SellerDashboardRepositoryImpl(this._dataSource);

  @override
  Future<MyResult<SellerDashboardEntity>> getDashboard(String period) {
    return _dataSource.getDashboard(period);
  }

  @override
  Future<MyResult<OrderEntity>> confirmOrder(String orderId) {
    return _dataSource.confirmOrder(orderId);
  }

  @override
  Future<MyResult<OrderEntity>> getOrderDetails(String orderId) {
    return _dataSource.getOrderDetails(orderId);
  }

  @override
  Future<MyResult<OrderEntity>> updateOrderStatus(String orderId, OrderStatus newStatus) {
    return _dataSource.updateOrderStatus(orderId, newStatus);
  }
}
