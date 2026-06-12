part of 'buyer_home_page_widgets_imports.dart';

class HomeTabContentWidget extends StatelessWidget {
  final HomeBloc homeBloc;
  final BannerCubit bannerCubit;
  final AddToCartCubit cartCubit;
  final void Function(int count) onBannerDataReady;
  final void Function(int index) onBannerSwipe;
  final Future<void> Function(String productId) onAddToCart;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;

  const HomeTabContentWidget({
    super.key,
    required this.homeBloc,
    required this.bannerCubit,
    required this.cartCubit,
    required this.onBannerDataReady,
    required this.onBannerSwipe,
    required this.onAddToCart,
    required this.onRefresh,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final topPadding = MediaQuery.of(context).padding.top;

    return Stack(
      children: [
        // Subtle background gradient for content area
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colors.primary.withValues(alpha: 0.05),
                  colors.background,
                ],
                stops: const [0.0, 0.45],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 80.r,
          left: -50.r,
          child: Container(
            width: 130.r,
            height: 130.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.tealColor.withValues(alpha: 0.04),
            ),
          ),
        ),
        RefreshIndicator(
          color: colors.tealColor,
          onRefresh: onRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // ── Attractive sliver header ──────────────────────────────────
              SliverPersistentHeader(
                pinned: true,
                delegate: _HomeHeaderDelegate(
                  topPadding: topPadding,
                  minExtent: topPadding + 116.h,
                  maxExtent: topPadding + 178.h,
                  colors: colors,
                  firstName: 'د. أحمد',
                  notificationCount: 3,
                  onBellTap: () =>
                      context.router.pushNamed('/notifications'),
                  onSearchTap: () =>
                      context.router.push(const SearchRoute()),
                ),
              ),
              // ── Content ───────────────────────────────────────────────────
              BlocBuilder<HomeBloc, GenericState<HomeState>>(
                bloc: homeBloc,
                builder: (context, state) {
                  final s = state.data;
                  if (s.isLoading) {
                    return const SliverToBoxAdapter(
                        child: HomeShimmerWidget());
                  }
                  if (s.hasError) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: _ErrorView(colors: colors, onRetry: onRetry),
                    );
                  }
                  return SliverToBoxAdapter(
                    child: HomeContentWidget(
                      entity: s.data!,
                      bannerCubit: bannerCubit,
                      cartCubit: cartCubit,
                      onBannerDataReady: onBannerDataReady,
                      onBannerSwipe: onBannerSwipe,
                      onAddToCart: onAddToCart,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Sliver header delegate ───────────────────────────────────────────────────

class _HomeHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double topPadding;
  @override
  final double minExtent;
  @override
  final double maxExtent;
  final AppColors colors;
  final String firstName;
  final int notificationCount;
  final VoidCallback onBellTap;
  final VoidCallback onSearchTap;

  const _HomeHeaderDelegate({
    required this.topPadding,
    required this.minExtent,
    required this.maxExtent,
    required this.colors,
    required this.firstName,
    required this.notificationCount,
    required this.onBellTap,
    required this.onSearchTap,
  });

  String get _todayDate =>
      DateFormat('EEEE، d MMMM', 'ar').format(DateTime.now());

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final t = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);

    // Expanded content fades out in the first 60% of scroll
    final expandedOpacity = (1.0 - t * 1.7).clamp(0.0, 1.0);
    // Collapsed title fades in in the last 60%
    final collapsedOpacity = ((t - 0.4) * 1.7).clamp(0.0, 1.0);
    // Decorative circles disappear faster
    final decorOpacity = (1.0 - t * 2.0).clamp(0.0, 1.0);
    // Bottom corners flatten as header collapses
    final cornerR = Radius.circular(28.r * (1.0 - t));

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.primaryLight],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: cornerR,
          bottomRight: cornerR,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.26),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // ── Decorative circles (fade out on collapse) ─────────────────
          if (decorOpacity > 0.01)
            Opacity(
              opacity: decorOpacity,
              child: Stack(
                children: [
                  Positioned(
                    top: -55.r,
                    right: -55.r,
                    child: Container(
                      width: 190.r,
                      height: 190.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 30.r,
                    left: -38.r,
                    child: Container(
                      width: 115.r,
                      height: 115.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.05),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ── Main content ──────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.only(
              left: 20.w,
              right: 20.w,
              top: topPadding + 14.h,
              bottom: 12.h,
            ),
            child: Column(
              children: [
                // Top area: crossfade expanded ↔ collapsed
                Expanded(
                  child: Stack(
                    children: [
                      // Expanded — avatar + greeting + date
                      if (expandedOpacity > 0.01)
                        Opacity(
                          opacity: expandedOpacity,
                          child: Row(
                            children: [
                              const _AvatarCircle(),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'صباح الخير، $firstName 👋',
                                      style: const AppTextStyle.s16_w700(
                                          color: Colors.white),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'اليوم $_todayDate',
                                      style: AppTextStyle.s12_w400(
                                        color: Colors.white
                                            .withValues(alpha: 0.80),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _BellButton(
                                  count: notificationCount,
                                  onTap: onBellTap),
                            ],
                          ),
                        ),

                      // Collapsed — compact title
                      if (collapsedOpacity > 0.01)
                        Opacity(
                          opacity: collapsedOpacity,
                          child: IgnorePointer(
                            ignoring: collapsedOpacity < 0.5,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'مرحباً، $firstName',
                                      style: const AppTextStyle.s16_w700(
                                          color: Colors.white),
                                    ),
                                  ),
                                  _BellButton(
                                      count: notificationCount,
                                      onTap: onBellTap),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Search bar — always pinned at the bottom of the header
                HomeSearchBarWidget(onTap: onSearchTap),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_HomeHeaderDelegate old) =>
      old.firstName != firstName ||
      old.notificationCount != notificationCount ||
      old.minExtent != minExtent;
}

// ─── Avatar circle ────────────────────────────────────────────────────────────

class _AvatarCircle extends StatelessWidget {
  const _AvatarCircle();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46.r,
      height: 46.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.38),
          width: 1.5,
        ),
      ),
      child: Icon(Icons.person_rounded, color: Colors.white, size: 22.r),
    );
  }
}

// ─── Notification bell ────────────────────────────────────────────────────────

class _BellButton extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _BellButton({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 40.r,
        height: 40.r,
        child: Stack(
          children: [
            Center(
              child: Icon(Icons.notifications_outlined,
                  color: Colors.white, size: 26.r),
            ),
            if (count > 0)
              Positioned(
                top: 4.r,
                right: 4.r,
                child: Container(
                  width: 16.r,
                  height: 16.r,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    count > 9 ? '9+' : '$count',
                    style: const AppTextStyle.s8_w400(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── Error view ───────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final AppColors colors;
  final VoidCallback onRetry;

  const _ErrorView({required this.colors, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.wifi_off_rounded,
              color: colors.subTextGreyColor, size: 48.r),
          SizedBox(height: 12.h),
          Text(
            'تعذّر تحميل البيانات',
            style: AppTextStyle.s14_w500(color: colors.textColor),
          ),
          SizedBox(height: 16.h),
          TextButton(
            onPressed: onRetry,
            child: Text(
              'إعادة المحاولة',
              style: AppTextStyle.s14_w500(color: colors.tealColor),
            ),
          ),
        ],
      ),
    );
  }
}
