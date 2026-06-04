import 'package:flutter_tdd/core/enums/order_status.dart';
export 'package:flutter_tdd/core/enums/order_status.dart';

class OrderEntity {
  final String id;
  final String orderNumber;
  final String buyerName;
  final String buyerInitial;
  final int itemsCount;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;

  const OrderEntity({
    required this.id,
    required this.orderNumber,
    required this.buyerName,
    required this.buyerInitial,
    required this.itemsCount,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
  });
}
