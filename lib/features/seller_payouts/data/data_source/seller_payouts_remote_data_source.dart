import 'package:flutter_tdd/core/enums/transaction_type.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/seller_payouts_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/transactions_page_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/withdrawal_entity.dart';

abstract class SellerPayoutsRemoteDataSource {
  Future<MyResult<SellerPayoutsEntity>> getPayouts();

  Future<MyResult<TransactionsPageEntity>> getTransactions({
    TransactionType type,
    String? cursor,
  });

  Future<MyResult<WithdrawalEntity>> requestWithdrawal({
    required double amount,
    required String bankAccountId,
  });
}
