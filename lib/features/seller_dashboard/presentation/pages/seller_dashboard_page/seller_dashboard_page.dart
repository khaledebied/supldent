part of 'seller_dashboard_page_imports.dart';

@RoutePage()
class SellerDashboardPage extends StatefulWidget {
  const SellerDashboardPage({super.key});

  @override
  State<SellerDashboardPage> createState() => _SellerDashboardPageState();
}

class _SellerDashboardPageState extends State<SellerDashboardPage> {
  late final SellerDashboardPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerDashboardPageController()..init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
        bloc: _controller.pendingCubit,
        builder: (context, pendingState) {
          final isPending = pendingState.data;
          return Column(
            children: [
              if (isPending)
                SellerPendingBannerWidget(onTap: _controller.approveSeller),

              Expanded(
                child: AbsorbPointer(
                  absorbing: isPending,
                  child: Opacity(
                    opacity: isPending ? 0.45 : 1.0,
                    child: BlocBuilder<GenericBloc<int>, GenericState<int>>(
                      bloc: _controller.tabCubit,
                      builder: (context, tabState) {
                        final currentTab = tabState.data;
                        return Column(
                          children: [
                            Expanded(
                              child: IndexedStack(
                                index: currentTab,
                                children: [
                                  DashboardHomeWidget(
                                    bloc: _controller.bloc,
                                    periodCubit: _controller.periodCubit,
                                  ),
                                  const StubTabWidget(label: 'منتجاتي'),
                                  const StubTabWidget(label: 'الطلبات'),
                                  const StubTabWidget(label: 'حسابي'),
                                ],
                              ),
                            ),
                            BlocBuilder<SellerDashboardBloc,
                                BaseState<SellerDashboardEntity>>(
                              bloc: _controller.bloc,
                              builder: (ctx, state) {
                                final pendingCount = state.maybeWhen(
                                  success: (_, e) => e?.pendingOrdersCount ?? 0,
                                  orElse: () => 0,
                                );
                                return SellerBottomNavWidget(
                                  currentIndex: currentTab,
                                  pendingCount: pendingCount,
                                  onTap: _controller.tabCubit.onUpdateData,
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
