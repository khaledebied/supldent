import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/repositories/seller_dashboard_repository.dart';

@injectable
class UpdateOrderStatusUseCase {
  final SellerDashboardRepository _repository;

  UpdateOrderStatusUseCase(this._repository);

  Future<MyResult<OrderEntity>> call(String orderId, OrderStatus newStatus) {
    return _repository.updateOrderStatus(orderId, newStatus);
  }
}
