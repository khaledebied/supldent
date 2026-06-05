part of 'notifications_page_imports.dart';

class NotificationsPageController {
  final filterCubit = GenericBloc<NotificationFilter>(NotificationFilter.all);
  final notificationsCubit =
      GenericBloc<List<NotificationEntity>>([]);

  final List<NotificationEntity> _all = [
    NotificationEntity(
      id: '1',
      type: NotificationType.newOrder,
      title: 'طلب جديد وارد',
      body: 'أضاف محمد أحمد طلباً جديداً بقيمة 1,200 ريال — 3 منتجات',
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      isRead: false,
      orderId: '#ORD-1021',
    ),
    NotificationEntity(
      id: '2',
      type: NotificationType.newOrder,
      title: 'طلب جديد وارد',
      body: 'أضافت سارة علي طلباً جديداً بقيمة 3,450 ريال — 5 منتجات',
      createdAt: DateTime.now().subtract(const Duration(minutes: 40)),
      isRead: false,
      orderId: '#ORD-1020',
    ),
    NotificationEntity(
      id: '3',
      type: NotificationType.lowStock,
      title: 'تنبيه: مخزون منخفض',
      body: 'منتج "إبرة طب أسنان 27G" وصل إلى 5 وحدات فقط، يرجى التجديد',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
      productId: 'PRD-042',
    ),
    NotificationEntity(
      id: '4',
      type: NotificationType.orderConfirmed,
      title: 'تم تأكيد الطلب',
      body: 'الطلب #ORD-1018 قيد التجهيز الآن — فاطمة حسن',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      isRead: true,
      orderId: '#ORD-1018',
    ),
    NotificationEntity(
      id: '5',
      type: NotificationType.payment,
      title: 'تم استلام دفعة',
      body: 'أُضيف مبلغ 2,200 ريال إلى محفظتك من الطلب #ORD-1015',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: true,
      orderId: '#ORD-1015',
    ),
    NotificationEntity(
      id: '6',
      type: NotificationType.orderShipped,
      title: 'تم شحن الطلب',
      body: 'الطلب #ORD-1016 في الطريق إلى ليلى محمود',
      createdAt: DateTime.now().subtract(const Duration(hours: 7)),
      isRead: true,
      orderId: '#ORD-1016',
    ),
    NotificationEntity(
      id: '7',
      type: NotificationType.lowStock,
      title: 'تنبيه: مخزون منخفض',
      body: 'منتج "قفازات لاتكس M" وصل إلى 8 وحدات فقط',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
      productId: 'PRD-011',
    ),
    NotificationEntity(
      id: '8',
      type: NotificationType.orderDelivered,
      title: 'تم التسليم بنجاح',
      body: 'استلم هاني عبدالله طلبه #ORD-1013 بنجاح',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
      orderId: '#ORD-1013',
    ),
    NotificationEntity(
      id: '9',
      type: NotificationType.orderCancelled,
      title: 'تم إلغاء الطلب',
      body: 'ألغى عمر خالد الطلب #ORD-1009. السبب: تغيير الرأي',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true,
      orderId: '#ORD-1009',
    ),
    NotificationEntity(
      id: '10',
      type: NotificationType.system,
      title: 'تحديث النظام',
      body: 'تم تحديث سياسة الإرجاع والاسترداد. يرجى الاطلاع على التفاصيل.',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
    ),
  ];

  void init() {
    _applyFilter();
  }

  int get unreadCount => _all.where((n) => !n.isRead).length;

  void onFilterChanged(NotificationFilter filter) {
    filterCubit.onUpdateData(filter);
    _applyFilter();
  }

  void _applyFilter() {
    final filter = filterCubit.state.data;
    List<NotificationEntity> result;
    switch (filter) {
      case NotificationFilter.all:
        result = List.of(_all);
        break;
      case NotificationFilter.unread:
        result = _all.where((n) => !n.isRead).toList();
        break;
      case NotificationFilter.orders:
        result = _all
            .where((n) =>
                n.type == NotificationType.newOrder ||
                n.type == NotificationType.orderConfirmed ||
                n.type == NotificationType.orderShipped ||
                n.type == NotificationType.orderDelivered ||
                n.type == NotificationType.orderCancelled)
            .toList();
        break;
      case NotificationFilter.stock:
        result = _all
            .where((n) => n.type == NotificationType.lowStock)
            .toList();
        break;
    }
    notificationsCubit.onUpdateData(result);
  }

  void markAllRead() {
    for (int i = 0; i < _all.length; i++) {
      _all[i] = _all[i].copyWith(isRead: true);
    }
    _applyFilter();
  }

  void markRead(String id) {
    final idx = _all.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    _all[idx] = _all[idx].copyWith(isRead: true);
    _applyFilter();
  }

  Future<void> refresh() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _applyFilter();
  }

  void dispose() {
    filterCubit.close();
    notificationsCubit.close();
  }
}
