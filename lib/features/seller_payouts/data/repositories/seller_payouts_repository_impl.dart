import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/transaction_type.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_payouts/data/data_source/seller_payouts_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/seller_payouts_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/transactions_page_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/withdrawal_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/repositories/seller_payouts_repository.dart';

@Injectable(as: SellerPayoutsRepository)
class SellerPayoutsRepositoryImpl implements SellerPayoutsRepository {
  final SellerPayoutsRemoteDataSource _dataSource;

  SellerPayoutsRepositoryImpl(this._dataSource);

  @override
  Future<MyResult<SellerPayoutsEntity>> getPayouts() {
    return _dataSource.getPayouts();
  }

  @override
  Future<MyResult<TransactionsPageEntity>> getTransactions({
    TransactionType type = TransactionType.all,
    String? cursor,
  }) {
    return _dataSource.getTransactions(type: type, cursor: cursor);
  }

  @override
  Future<MyResult<WithdrawalEntity>> requestWithdrawal({
    required double amount,
    required String bankAccountId,
  }) {
    return _dataSource.requestWithdrawal(
      amount: amount,
      bankAccountId: bankAccountId,
    );
  }
}
