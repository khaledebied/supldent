part of 'seller_dashboard_page_widgets_imports.dart';

class SellerHeaderWidget extends StatelessWidget {
  const SellerHeaderWidget({
    super.key,
    required this.storeName,
    required this.notificationCount,
  });

  final String storeName;
  final int notificationCount;

  String _todayDate() {
    final now = DateTime.now();
    const months = [
      'يناير', 'فبراير', 'مارس', 'إبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colors.sellerOrangeDark,
            colors.sellerOrange,
            colors.sellerOrangeLight,
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            left: -30,
            child: _DecorCircle(size: 150.r, opacity: 0.07),
          ),
          Positioned(
            bottom: -20,
            left: 60.w,
            child: _DecorCircle(size: 90.r, opacity: 0.06),
          ),
          Positioned(
            top: 20,
            left: -10,
            child: _DecorCircle(size: 60.r, opacity: 0.05),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 18.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 46.r,
                        height: 46.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.2),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            storeName.isNotEmpty ? storeName[0] : 'م',
                            style: const AppTextStyle.s20_w700(
                                color: Colors.white),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'أهلاً بك 👋',
                            style: AppTextStyle.s12_w400(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            storeName,
                            style: const AppTextStyle.s18_w700(
                                color: Colors.white),
                          ),
                        ],
                      ),
                      const Spacer(),
                      _NotificationBell(count: notificationCount),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 12.w, vertical: 7.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.calendar_today_rounded,
                            color: Colors.white.withValues(alpha: 0.85),
                            size: 12.r),
                        SizedBox(width: 5.w),
                        Text(
                          _todayDate(),
                          style: AppTextStyle.s11_w500(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorCircle extends StatelessWidget {
  const _DecorCircle({required this.size, required this.opacity});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: () => context.router.push(const NotificationsRoute()),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 38.r,
            height: 38.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.2),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),
            child: Icon(Icons.notifications_none_rounded,
                color: Colors.white, size: 20.r),
          ),
          if (count > 0)
            Positioned(
              top: -2,
              left: -2,
              child: Container(
                padding: EdgeInsets.all(3.5.r),
                decoration: BoxDecoration(
                  color: colors.snackBarRedError,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
