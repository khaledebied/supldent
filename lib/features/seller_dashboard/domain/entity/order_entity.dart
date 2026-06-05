import 'package:flutter_tdd/core/enums/order_status.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_item_entity.dart';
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

  // Rich detail fields — populated by getOrderDetails use case
  final String? buyerPhone;
  final String? buyerAddress;
  final String? paymentMethod;
  final String? deliveryNotes;
  final List<OrderItemEntity> items;
  final double deliveryFee;
  final double discount;
  /// Maps each completed/current status to the time it occurred.
  final Map<OrderStatus, DateTime> statusTimestamps;

  double get subtotal => items.isEmpty
      ? totalAmount - deliveryFee + discount
      : items.fold(0, (sum, i) => sum + i.lineTotal);

  const OrderEntity({
    required this.id,
    required this.orderNumber,
    required this.buyerName,
    required this.buyerInitial,
    required this.itemsCount,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    this.buyerPhone,
    this.buyerAddress,
    this.paymentMethod,
    this.deliveryNotes,
    this.items = const [],
    this.deliveryFee = 0,
    this.discount = 0,
    this.statusTimestamps = const {},
  });

  OrderEntity copyWith({OrderStatus? status}) {
    return OrderEntity(
      id: id,
      orderNumber: orderNumber,
      buyerName: buyerName,
      buyerInitial: buyerInitial,
      itemsCount: itemsCount,
      totalAmount: totalAmount,
      status: status ?? this.status,
      createdAt: createdAt,
      buyerPhone: buyerPhone,
      buyerAddress: buyerAddress,
      paymentMethod: paymentMethod,
      deliveryNotes: deliveryNotes,
      items: items,
      deliveryFee: deliveryFee,
      discount: discount,
      statusTimestamps: statusTimestamps,
    );
  }
}
