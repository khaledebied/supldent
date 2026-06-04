part of 'seller_all_pending_orders_page_imports.dart';

class SellerAllPendingOrdersPageController {
  final filterCubit =
      GenericBloc<PendingOrderTimeFilter>(PendingOrderTimeFilter.all);
  final ordersCubit = GenericBloc<List<OrderEntity>>(_mockPendingOrders);

  static final List<OrderEntity> _mockPendingOrders = [
    OrderEntity(
      id: 'p1',
      orderNumber: '#ORD-1021',
      buyerName: 'محمد أحمد',
      buyerInitial: 'م',
      itemsCount: 3,
      totalAmount: 1200,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    OrderEntity(
      id: 'p2',
      orderNumber: '#ORD-1020',
      buyerName: 'سارة علي',
      buyerInitial: 'س',
      itemsCount: 5,
      totalAmount: 3450,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
    OrderEntity(
      id: 'p3',
      orderNumber: '#ORD-1019',
      buyerName: 'نور إبراهيم',
      buyerInitial: 'ن',
      itemsCount: 2,
      totalAmount: 780,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    OrderEntity(
      id: 'p4',
      orderNumber: '#ORD-1018',
      buyerName: 'هاني عبدالله',
      buyerInitial: 'ه',
      itemsCount: 7,
      totalAmount: 5600,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    OrderEntity(
      id: 'p5',
      orderNumber: '#ORD-1015',
      buyerName: 'رنا طارق',
      buyerInitial: 'ر',
      itemsCount: 4,
      totalAmount: 2100,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    OrderEntity(
      id: 'p6',
      orderNumber: '#ORD-1014',
      buyerName: 'وليد جمال',
      buyerInitial: 'و',
      itemsCount: 6,
      totalAmount: 4200,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    OrderEntity(
      id: 'p7',
      orderNumber: '#ORD-1013',
      buyerName: 'أحمد سامي',
      buyerInitial: 'أ',
      itemsCount: 1,
      totalAmount: 320,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  List<OrderEntity> filteredOrders(PendingOrderTimeFilter filter) {
    final now = DateTime.now();
    final orders = ordersCubit.state.data;
    switch (filter) {
      case PendingOrderTimeFilter.all:
        return orders;
      case PendingOrderTimeFilter.today:
        return orders
            .where((o) => now.difference(o.createdAt).inHours < 24)
            .toList();
      case PendingOrderTimeFilter.thisWeek:
        return orders
            .where((o) => now.difference(o.createdAt).inDays < 7)
            .toList();
    }
  }

  void confirmOrder(String orderId) {
    final updated =
        ordersCubit.state.data.where((o) => o.id != orderId).toList();
    ordersCubit.onUpdateData(updated);
  }

  void dispose() {
    filterCubit.close();
    ordersCubit.close();
  }
}
