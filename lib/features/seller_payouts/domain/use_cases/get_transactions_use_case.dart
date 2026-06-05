import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/transaction_type.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/transactions_page_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/repositories/seller_payouts_repository.dart';

@injectable
class GetTransactionsUseCase {
  final SellerPayoutsRepository _repository;

  GetTransactionsUseCase(this._repository);

  Future<MyResult<TransactionsPageEntity>> call({
    TransactionType type = TransactionType.all,
    String? cursor,
  }) {
    return _repository.getTransactions(type: type, cursor: cursor);
  }
}
