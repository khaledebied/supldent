import 'package:flutter_tdd/features/seller_payouts/domain/entity/transaction_entity.dart';

class TransactionsPageEntity {
  final List<TransactionEntity> transactions;
  final String? nextCursor;
  final bool hasMore;

  const TransactionsPageEntity({
    required this.transactions,
    this.nextCursor,
    this.hasMore = false,
  });
}
