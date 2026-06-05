import 'package:flutter_tdd/core/enums/transaction_type.dart';

class TransactionEntity {
  final String id;
  final TransactionType type;
  final double amount;
  final String description;
  final DateTime date;
  final String status;

  bool get isIncoming => type == TransactionType.orderPayment;

  const TransactionEntity({
    required this.id,
    required this.type,
    required this.amount,
    required this.description,
    required this.date,
    required this.status,
  });
}
