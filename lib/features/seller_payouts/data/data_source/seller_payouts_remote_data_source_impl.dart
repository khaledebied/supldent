import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/transaction_type.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_payouts/data/data_source/seller_payouts_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/bank_account_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/seller_payouts_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/transaction_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/transactions_page_entity.dart';
import 'package:flutter_tdd/features/seller_payouts/domain/entity/withdrawal_entity.dart';

@Injectable(as: SellerPayoutsRemoteDataSource)
class SellerPayoutsRemoteDataSourceImpl
    implements SellerPayoutsRemoteDataSource {
  double _availableBalance = 2450.0;

  @override
  Future<MyResult<SellerPayoutsEntity>> getPayouts() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return MyResult.isSuccess(
      SellerPayoutsEntity(
        availableBalance: _availableBalance,
        pendingBalance: 850.0,
        totalWithdrawn: 12000.0,
        bankAccount: const BankAccountEntity(
          id: 'ba1',
          bankName: 'البنك الأهلي المصري',
          maskedAccountNumber: '****٤٥٦٧',
        ),
      ),
    );
  }

  @override
  Future<MyResult<TransactionsPageEntity>> getTransactions({
    TransactionType type = TransactionType.all,
    String? cursor,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final now = DateTime.now();
    final allTransactions = [
      TransactionEntity(
        id: 't1',
        type: TransactionType.orderPayment,
        amount: 450.0,
        description: 'مدفوعات طلب #ORD-1021',
        date: now.subtract(const Duration(days: 1)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't2',
        type: TransactionType.withdrawal,
        amount: 1000.0,
        description: 'سحب رصيد',
        date: now.subtract(const Duration(days: 2)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't3',
        type: TransactionType.orderPayment,
        amount: 890.0,
        description: 'مدفوعات طلب #ORD-1020',
        date: now.subtract(const Duration(days: 3)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't4',
        type: TransactionType.orderPayment,
        amount: 320.0,
        description: 'مدفوعات طلب #ORD-1019',
        date: now.subtract(const Duration(days: 5)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't5',
        type: TransactionType.withdrawal,
        amount: 2000.0,
        description: 'سحب رصيد',
        date: now.subtract(const Duration(days: 7)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't6',
        type: TransactionType.orderPayment,
        amount: 1200.0,
        description: 'مدفوعات طلب #ORD-1015',
        date: now.subtract(const Duration(days: 10)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't7',
        type: TransactionType.orderPayment,
        amount: 780.0,
        description: 'مدفوعات طلب #ORD-1014',
        date: now.subtract(const Duration(days: 12)),
        status: 'مكتمل',
      ),
      TransactionEntity(
        id: 't8',
        type: TransactionType.withdrawal,
        amount: 500.0,
        description: 'سحب رصيد',
        date: now.subtract(const Duration(days: 15)),
        status: 'مكتمل',
      ),
    ];

    final filtered = type == TransactionType.all
        ? allTransactions
        : allTransactions.where((t) => t.type == type).toList();

    return MyResult.isSuccess(
      TransactionsPageEntity(transactions: filtered, hasMore: false),
    );
  }

  @override
  Future<MyResult<WithdrawalEntity>> requestWithdrawal({
    required double amount,
    required String bankAccountId,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    _availableBalance -= amount;
    return MyResult.isSuccess(
      WithdrawalEntity(
        id: 'w${DateTime.now().millisecondsSinceEpoch}',
        amount: amount,
        requestedAt: DateTime.now(),
        status: 'قيد المعالجة',
      ),
    );
  }
}
