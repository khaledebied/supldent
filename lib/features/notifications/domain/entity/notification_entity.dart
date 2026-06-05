enum NotificationType {
  newOrder,
  orderConfirmed,
  orderShipped,
  orderDelivered,
  orderCancelled,
  lowStock,
  payment,
  system,
}

enum NotificationFilter { all, unread, orders, stock }

class NotificationEntity {
  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;
  final String? orderId;
  final String? productId;

  const NotificationEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    this.isRead = false,
    this.orderId,
    this.productId,
  });

  NotificationEntity copyWith({bool? isRead}) {
    return NotificationEntity(
      id: id,
      type: type,
      title: title,
      body: body,
      createdAt: createdAt,
      isRead: isRead ?? this.isRead,
      orderId: orderId,
      productId: productId,
    );
  }
}
