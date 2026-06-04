import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/repositories/seller_dashboard_repository.dart';

@injectable
class GetDashboardUseCase {
  final SellerDashboardRepository _repository;

  GetDashboardUseCase(this._repository);

  Future<MyResult<SellerDashboardEntity>> call(String period) {
    return _repository.getDashboard(period);
  }
}
