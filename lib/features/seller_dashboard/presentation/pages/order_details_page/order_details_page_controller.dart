part of 'order_details_page_imports.dart';

class OrderDetailsPageController {
  late final BaseBloc<OrderEntity> bloc;
  late final GetOrderDetailsUseCase _getDetails;
  late final UpdateOrderStatusUseCase _updateStatus;

  void init() {
    bloc = BaseBloc<OrderEntity>();
    _getDetails = getIt<GetOrderDetailsUseCase>();
    _updateStatus = getIt<UpdateOrderStatusUseCase>();
  }

  Future<void> loadOrder(String orderId) async {
    bloc.loadingState();
    final result = await _getDetails(orderId);
    result.when(
      isSuccess: (order) => bloc.successState(order),
      isError: (error) =>
          bloc.failedState(error, () => loadOrder(orderId)),
    );
  }

  Future<void> advanceStatus(BuildContext context) async {
    final current = bloc.data;
    if (current == null) return;
    final next = _nextStatus(current.status);
    if (next == null) return;

    final result = await _updateStatus(current.id, next);
    result.when(
      isSuccess: (updated) {
        if (updated == null) return;
        bloc.successState(updated);
        AppSnackBar.showSuccessSnackBar(_advanceSuccessMsg(next));
      },
      isError: (error) => AppSnackBar.showErrorSnackBar(error: error),
    );
  }

  OrderStatus? _nextStatus(OrderStatus current) {
    switch (current) {
      case OrderStatus.newOrder:
        return OrderStatus.confirmed;
      case OrderStatus.confirmed:
        return OrderStatus.processing;
      case OrderStatus.processing:
        return OrderStatus.shipped;
      case OrderStatus.shipped:
        return OrderStatus.delivered;
      case OrderStatus.delivered:
      case OrderStatus.cancelled:
        return null;
    }
  }

  String? actionLabel(OrderStatus? status) {
    switch (status) {
      case OrderStatus.newOrder:
        return 'تأكيد الطلب';
      case OrderStatus.confirmed:
        return 'بدء التجهيز';
      case OrderStatus.processing:
        return 'تعليم كمشحون';
      case OrderStatus.shipped:
        return 'تأكيد الاستلام';
      default:
        return null;
    }
  }

  String _advanceSuccessMsg(OrderStatus next) {
    switch (next) {
      case OrderStatus.confirmed:
        return 'تم تأكيد الطلب بنجاح';
      case OrderStatus.processing:
        return 'تم بدء تجهيز الطلب';
      case OrderStatus.shipped:
        return 'تم تعليم الطلب كمشحون';
      case OrderStatus.delivered:
        return 'تم تأكيد استلام الطلب';
      default:
        return 'تم تحديث حالة الطلب';
    }
  }

  void dispose() {
    bloc.close();
  }
}
