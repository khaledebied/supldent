part of 'seller_all_orders_page_imports.dart';

class SellerAllOrdersPageController {
  final tabCubit = GenericBloc<int>(0);
  final currentOrdersCubit = GenericBloc<List<OrderEntity>>([]);

  final List<OrderEntity> _orders = [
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
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    OrderEntity(
      id: '3',
      orderNumber: '#ORD-1019',
      buyerName: 'عمر خالد',
      buyerInitial: 'ع',
      itemsCount: 2,
      totalAmount: 780,
      status: OrderStatus.newOrder,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    OrderEntity(
      id: '4',
      orderNumber: '#ORD-1018',
      buyerName: 'فاطمة حسن',
      buyerInitial: 'ف',
      itemsCount: 4,
      totalAmount: 2200,
      status: OrderStatus.confirmed,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    OrderEntity(
      id: '5',
      orderNumber: '#ORD-1017',
      buyerName: 'أحمد سامي',
      buyerInitial: 'أ',
      itemsCount: 1,
      totalAmount: 320,
      status: OrderStatus.processing,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    OrderEntity(
      id: '6',
      orderNumber: '#ORD-1016',
      buyerName: 'ليلى محمود',
      buyerInitial: 'ل',
      itemsCount: 7,
      totalAmount: 5600,
      status: OrderStatus.shipped,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    OrderEntity(
      id: '7',
      orderNumber: '#ORD-1015',
      buyerName: 'كريم يوسف',
      buyerInitial: 'ك',
      itemsCount: 6,
      totalAmount: 4200,
      status: OrderStatus.shipped,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    OrderEntity(
      id: '8',
      orderNumber: '#ORD-1014',
      buyerName: 'نور إبراهيم',
      buyerInitial: 'ن',
      itemsCount: 2,
      totalAmount: 950,
      status: OrderStatus.delivered,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    OrderEntity(
      id: '9',
      orderNumber: '#ORD-1013',
      buyerName: 'هاني عبدالله',
      buyerInitial: 'ه',
      itemsCount: 3,
      totalAmount: 1750,
      status: OrderStatus.delivered,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  GenericBloc<int>? _externalCountCubit;

  void init({GenericBloc<int>? externalCountCubit}) {
    _externalCountCubit = externalCountCubit;
    _syncList();
  }

  int get totalCount => _orders
      .where((o) => o.status != OrderStatus.cancelled)
      .length;

  List<OrderEntity> ordersForTab(int tab) {
    switch (tab) {
      case 0:
        return _orders
            .where((o) => o.status == OrderStatus.newOrder)
            .toList();
      case 1:
        return _orders
            .where((o) =>
                o.status == OrderStatus.confirmed ||
                o.status == OrderStatus.processing)
            .toList();
      case 2:
        return _orders
            .where((o) => o.status == OrderStatus.shipped)
            .toList();
      case 3:
        return _orders
            .where((o) => o.status == OrderStatus.delivered)
            .toList();
      default:
        return [];
    }
  }

  int countForTab(int tab) => ordersForTab(tab).length;

  void onTabChanged(int tab) {
    tabCubit.onUpdateData(tab);
    _syncList();
  }

  void _syncList() {
    final tab = tabCubit.state.data;
    currentOrdersCubit.onUpdateData(List.of(ordersForTab(tab)));
    _externalCountCubit?.onUpdateData(countForTab(0));
  }

  Future<void> confirmOrder(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx == -1) return;
    _orders[idx] = _orders[idx].copyWith(status: OrderStatus.confirmed);
    _syncList();
    AppSnackBar.showSuccessSnackBar('تم تأكيد الطلب بنجاح');
  }

  Future<void> rejectOrder(String orderId, String reason) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx == -1) return;
    _orders[idx] = _orders[idx].copyWith(status: OrderStatus.cancelled);
    _syncList();
    AppSnackBar.showSuccessSnackBar('تم رفض الطلب');
  }

  Future<void> packOrder(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx == -1) return;
    _orders[idx] = _orders[idx].copyWith(status: OrderStatus.processing);
    _syncList();
    AppSnackBar.showSuccessSnackBar('تم بدء تجهيز الطلب');
  }

  Future<void> shipOrder(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx == -1) return;
    _orders[idx] = _orders[idx].copyWith(status: OrderStatus.shipped);
    _syncList();
    AppSnackBar.showSuccessSnackBar('تم تعليم الطلب كمشحون');
  }

  Future<void> refresh() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _syncList();
  }

  void dispose() {
    tabCubit.close();
    currentOrdersCubit.close();
  }
}
