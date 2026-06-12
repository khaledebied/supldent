part of 'buyer_home_page_imports.dart';

@RoutePage()
class BuyerHomePage extends StatefulWidget {
  const BuyerHomePage({super.key});

  @override
  State<BuyerHomePage> createState() => _BuyerHomePageState();
}

class _BuyerHomePageState extends State<BuyerHomePage> {
  late final BuyerHomePageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = BuyerHomePageController()..init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _controller.homeBloc),
        BlocProvider.value(value: _controller.bannerCubit),
        BlocProvider.value(value: _controller.cartCubit),
        BlocProvider.value(value: _controller.tabCubit),
      ],
      child: Scaffold(
        backgroundColor: colors.background,
        body: BlocBuilder<GenericBloc<int>, GenericState<int>>(
          bloc: _controller.tabCubit,
          builder: (context, tabState) {
            final currentTab = tabState.data;
            return Column(
              children: [
                Expanded(
                  child: IndexedStack(
                    index: currentTab,
                    children: [
                      HomeTabContentWidget(
                        homeBloc: _controller.homeBloc,
                        bannerCubit: _controller.bannerCubit,
                        cartCubit: _controller.cartCubit,
                        onBannerDataReady: _controller.onBannerDataReady,
                        onBannerSwipe: _controller.onBannerSwipe,
                        onAddToCart: _controller.addToCart,
                        onRefresh: _controller.refresh,
                        onRetry: _controller.retry,
                      ),
                      const ComingSoonTabWidget(
                        icon: Icons.grid_view_rounded,
                        label: 'المنتجات',
                      ),
                      const ComingSoonTabWidget(
                        icon: Icons.receipt_long_rounded,
                        label: 'طلباتي',
                      ),
                      const ComingSoonTabWidget(
                        icon: Icons.person_rounded,
                        label: 'حسابي',
                      ),
                    ],
                  ),
                ),
                BuyerBottomNavWidget(
                  currentIndex: currentTab,
                  onTap: (index) => _controller.onTabTap(context, index),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
