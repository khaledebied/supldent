part of 'seller_all_orders_page_imports.dart';

class SellerAllOrdersPageController {
  final filterCubit = GenericBloc<OrderStatus?>(null);

  static final List<OrderEntity> _mockOrders = [
    OrderEntity(
      id: '1',
      orderNumber: '#ORD-1021',
      buyerName: 'محمد أحمد',
      buyerInitial: 'م',
      itemsCount: 3,
      totalAmount: 1200,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    OrderEntity(
      id: '2',
      orderNumber: '#ORD-1020',
      buyerName: 'سارة علي',
      buyerInitial: 'س',
      itemsCount: 5,
      totalAmount: 3450,
      status: OrderStatus.confirmed,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    OrderEntity(
      id: '3',
      orderNumber: '#ORD-1019',
      buyerName: 'عمر خالد',
      buyerInitial: 'ع',
      itemsCount: 2,
      totalAmount: 780,
      status: OrderStatus.processing,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    OrderEntity(
      id: '4',
      orderNumber: '#ORD-1018',
      buyerName: 'فاطمة حسن',
      buyerInitial: 'ف',
      itemsCount: 7,
      totalAmount: 5600,
      status: OrderStatus.shipped,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    OrderEntity(
      id: '5',
      orderNumber: '#ORD-1017',
      buyerName: 'أحمد سامي',
      buyerInitial: 'أ',
      itemsCount: 1,
      totalAmount: 320,
      status: OrderStatus.delivered,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    OrderEntity(
      id: '6',
      orderNumber: '#ORD-1016',
      buyerName: 'ليلى محمود',
      buyerInitial: 'ل',
      itemsCount: 4,
      totalAmount: 2100,
      status: OrderStatus.cancelled,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    OrderEntity(
      id: '7',
      orderNumber: '#ORD-1015',
      buyerName: 'كريم يوسف',
      buyerInitial: 'ك',
      itemsCount: 6,
      totalAmount: 4200,
      status: OrderStatus.delivered,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    OrderEntity(
      id: '8',
      orderNumber: '#ORD-1014',
      buyerName: 'نور إبراهيم',
      buyerInitial: 'ن',
      itemsCount: 2,
      totalAmount: 950,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    OrderEntity(
      id: '9',
      orderNumber: '#ORD-1013',
      buyerName: 'هاني عبدالله',
      buyerInitial: 'ه',
      itemsCount: 3,
      totalAmount: 1750,
      status: OrderStatus.shipped,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    OrderEntity(
      id: '10',
      orderNumber: '#ORD-1012',
      buyerName: 'رنا طارق',
      buyerInitial: 'ر',
      itemsCount: 8,
      totalAmount: 6800,
      status: OrderStatus.confirmed,
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    OrderEntity(
      id: '11',
      orderNumber: '#ORD-1011',
      buyerName: 'منى سعيد',
      buyerInitial: 'م',
      itemsCount: 1,
      totalAmount: 440,
      status: OrderStatus.processing,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    OrderEntity(
      id: '12',
      orderNumber: '#ORD-1010',
      buyerName: 'وليد جمال',
      buyerInitial: 'و',
      itemsCount: 5,
      totalAmount: 3100,
      status: OrderStatus.cancelled,
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
  ];

  List<OrderEntity> filteredOrders(OrderStatus? status) {
    if (status == null) return _mockOrders;
    return _mockOrders.where((o) => o.status == status).toList();
  }

  void dispose() {
    filterCubit.close();
  }
}
