part of 'notifications_settings_page_imports.dart';

class _NotificationPrefs {
  bool newOrders;
  bool orderUpdates;
  bool stockAlerts;
  bool promotions;

  _NotificationPrefs({
    this.newOrders = true,
    this.orderUpdates = true,
    this.stockAlerts = true,
    this.promotions = false,
  });

  _NotificationPrefs copyWith({
    bool? newOrders,
    bool? orderUpdates,
    bool? stockAlerts,
    bool? promotions,
  }) {
    return _NotificationPrefs(
      newOrders: newOrders ?? this.newOrders,
      orderUpdates: orderUpdates ?? this.orderUpdates,
      stockAlerts: stockAlerts ?? this.stockAlerts,
      promotions: promotions ?? this.promotions,
    );
  }
}

class NotificationsSettingsPageController {
  final prefsCubit = GenericBloc<_NotificationPrefs>(_NotificationPrefs());

  void toggleNewOrders(bool value) {
    prefsCubit.onUpdateData(
      prefsCubit.state.data.copyWith(newOrders: value),
    );
  }

  void toggleOrderUpdates(bool value) {
    prefsCubit.onUpdateData(
      prefsCubit.state.data.copyWith(orderUpdates: value),
    );
  }

  void toggleStockAlerts(bool value) {
    prefsCubit.onUpdateData(
      prefsCubit.state.data.copyWith(stockAlerts: value),
    );
  }

  void togglePromotions(bool value) {
    prefsCubit.onUpdateData(
      prefsCubit.state.data.copyWith(promotions: value),
    );
  }

  Future<void> onSave(BuildContext context) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (!context.mounted) return;
    context.router.maybePop();
  }

  void dispose() {
    prefsCubit.close();
  }
}
