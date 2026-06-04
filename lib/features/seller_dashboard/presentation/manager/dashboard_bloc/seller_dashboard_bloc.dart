import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/use_cases/confirm_order_use_case.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/use_cases/get_dashboard_use_case.dart';

@injectable
class SellerDashboardBloc extends BaseBloc<SellerDashboardEntity> {
  final GetDashboardUseCase _getDashboard;
  final ConfirmOrderUseCase _confirmOrder;

  SellerDashboardBloc(this._getDashboard, this._confirmOrder);

  Future<void> loadDashboard({String period = 'week'}) async {
    loadingState();
    final result = await _getDashboard(period);
    result.when(
      isSuccess: (entity) => successState(entity),
      isError: (error) => failedState(error, () => loadDashboard(period: period)),
    );
  }

  Future<void> confirmOrder(String orderId) async {
    final result = await _confirmOrder(orderId);
    result.when(
      isSuccess: (_) {
        final current = data;
        if (current == null) return;
        final updatedPending = current.pendingOrders
            .where((o) => o.id != orderId)
            .toList();
        final updated = current.copyWith(
          pendingOrders: updatedPending,
          pendingOrdersCount: updatedPending.length,
        );
        successState(updated);
        AppSnackBar.showSuccessSnackBar('تم تأكيد الطلب بنجاح');
      },
      isError: (error) => AppSnackBar.showErrorSnackBar(error: error),
    );
  }
}
