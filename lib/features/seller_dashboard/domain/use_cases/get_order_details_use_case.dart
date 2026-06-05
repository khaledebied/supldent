import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/repositories/seller_dashboard_repository.dart';

@injectable
class GetOrderDetailsUseCase {
  final SellerDashboardRepository _repository;

  GetOrderDetailsUseCase(this._repository);

  Future<MyResult<OrderEntity>> call(String orderId) {
    return _repository.getOrderDetails(orderId);
  }
}
