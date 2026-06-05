import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';

abstract class SellerDashboardRemoteDataSource {
  Future<MyResult<SellerDashboardEntity>> getDashboard(String period);
  Future<MyResult<OrderEntity>> confirmOrder(String orderId);
  Future<MyResult<OrderEntity>> getOrderDetails(String orderId);
  Future<MyResult<OrderEntity>> updateOrderStatus(String orderId, OrderStatus newStatus);
}
