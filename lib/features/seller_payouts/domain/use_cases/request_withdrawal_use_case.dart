import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/withdrawal_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/repositories/seller_payouts_repository.dart';

@injectable
class RequestWithdrawalUseCase {
  final SellerPayoutsRepository _repository;

  RequestWithdrawalUseCase(this._repository);

  Future<MyResult<WithdrawalEntity>> call({
    required double amount,
    required String bankAccountId,
  }) {
    return _repository.requestWithdrawal(
      amount: amount,
      bankAccountId: bankAccountId,
    );
  }
}
