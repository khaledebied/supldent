part of 'seller_dashboard_page_imports.dart';

class SellerDashboardPageController {
  late final SellerDashboardBloc bloc;
  late final ChartPeriodCubit periodCubit;
  final tabCubit = GenericBloc<int>(0);
  final pendingCubit = GenericBloc<bool>(false);
  final newOrdersCountCubit = GenericBloc<int>(0);

  void init() {
    bloc = getIt<SellerDashboardBloc>();
    periodCubit = getIt<ChartPeriodCubit>();
    bloc.loadDashboard();
    loadPendingStatus();
  }

  Future<void> loadPendingStatus() async {
    final status = await StorageHelper.instance.getSellerStatus();
    pendingCubit.onUpdateData(status == 'pending');
  }

  Future<void> approveSeller() async {
    await StorageHelper.instance.saveSellerStatus('approved');
    pendingCubit.onUpdateData(false);
  }

  void onTabTap(BuildContext context, int index) {
    tabCubit.onUpdateData(index);
  }

  void dispose() {
    bloc.close();
    periodCubit.close();
    tabCubit.close();
    pendingCubit.close();
    newOrdersCountCubit.close();
  }
}
