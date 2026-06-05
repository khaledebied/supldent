import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/seller_payouts_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/repositories/seller_payouts_repository.dart';

@injectable
class GetPayoutsUseCase {
  final SellerPayoutsRepository _repository;

  GetPayoutsUseCase(this._repository);

  Future<MyResult<SellerPayoutsEntity>> call() {
    return _repository.getPayouts();
  }
}
