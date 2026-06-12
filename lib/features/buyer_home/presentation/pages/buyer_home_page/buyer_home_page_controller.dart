part of 'buyer_home_page_imports.dart';

class BuyerHomePageController {
  late final HomeBloc homeBloc;
  late final BannerCubit bannerCubit;
  late final AddToCartCubit cartCubit;
  late final GenericBloc<int> tabCubit;

  Timer? _autoScrollTimer;
  Timer? _resumeTimer;
  int _bannerCount = 0;

  static const _autoScrollInterval = Duration(seconds: 4);
  static const _resumeDelay = Duration(seconds: 3);

  void init() {
    homeBloc = HomeBloc();
    bannerCubit = BannerCubit();
    cartCubit = AddToCartCubit();
    tabCubit = GenericBloc<int>(0);
    _loadHome();
  }

  Future<void> _loadHome() async {
    homeBloc.onUpdateData(HomeState.loading);
    final result = await getIt<GetHomeUseCase>()(NoParams());
    result.when(
      isSuccess: (entity) => homeBloc.onUpdateData(HomeState(data: entity)),
      isError: (_) => homeBloc.onUpdateData(HomeState.error),
    );
  }

  Future<void> refresh() => _loadHome();

  void retry() => _loadHome();

  void onBannerDataReady(int count) {
    _bannerCount = count;
    if (_bannerCount > 1) _startAutoScroll();
  }

  void onBannerSwipe(int index) {
    _autoScrollTimer?.cancel();
    _resumeTimer?.cancel();
    bannerCubit.onUpdateData(
      bannerCubit.state.data
          .copyWith(currentIndex: index, isAutoScrolling: false),
    );
    _resumeTimer = Timer(_resumeDelay, _startAutoScroll);
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    bannerCubit
        .onUpdateData(bannerCubit.state.data.copyWith(isAutoScrolling: true));
    _autoScrollTimer =
        Timer.periodic(_autoScrollInterval, (_) => _advanceBanner());
  }

  void _advanceBanner() {
    if (_bannerCount == 0) return;
    final next = (bannerCubit.state.data.currentIndex + 1) % _bannerCount;
    bannerCubit.onUpdateData(bannerCubit.state.data.copyWith(currentIndex: next));
  }

  Future<void> addToCart(String productId) async {
    final current = Map<String, CartButtonState>.from(cartCubit.state.data);
    current[productId] = CartButtonState.loading;
    cartCubit.onUpdateData(current);

    final result =
        await getIt<AddToCartUseCase>()(AddToCartParams(productId: productId));

    final updated = Map<String, CartButtonState>.from(cartCubit.state.data);
    if (result.isSuccess) {
      updated[productId] = CartButtonState.added;
      cartCubit.onUpdateData(updated);
      await Future<void>.delayed(const Duration(seconds: 2));
      final reset = Map<String, CartButtonState>.from(cartCubit.state.data);
      reset[productId] = CartButtonState.idle;
      cartCubit.onUpdateData(reset);
    } else {
      updated[productId] = CartButtonState.idle;
      cartCubit.onUpdateData(updated);
    }
  }

  void onTabTap(BuildContext context, int index) {
    switch (index) {
      case 1:
        context.router.push(CatalogRoute());
      case 2:
      case 3:
        break;
      default:
        tabCubit.onUpdateData(index);
    }
  }

  void dispose() {
    _autoScrollTimer?.cancel();
    _resumeTimer?.cancel();
    homeBloc.close();
    bannerCubit.close();
    cartCubit.close();
    tabCubit.close();
  }
}
