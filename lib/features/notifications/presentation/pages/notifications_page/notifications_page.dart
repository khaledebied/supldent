part of 'notifications_page_imports.dart';

@RoutePage()
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  late final NotificationsPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = NotificationsPageController()..init();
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
      body: Column(
        children: [
          _buildHeader(context, colors),
          Expanded(child: _buildBody(context, colors)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppColors colors) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12.h,
        bottom: 16.h,
        left: 16.w,
        right: 16.w,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.sellerOrangeDark, colors.sellerOrange],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.sellerOrange.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.router.maybePop(),
            child: Container(
              width: 36.r,
              height: 36.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.2),
              ),
              child: Icon(Icons.arrow_back, color: Colors.white, size: 18.r),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'الإشعارات',
              style: AppTextStyle.s20_w700(color: Colors.white),
            ),
          ),
          BlocBuilder<GenericBloc<List<NotificationEntity>>,
              GenericState<List<NotificationEntity>>>(
            bloc: _controller.notificationsCubit,
            builder: (_, __) {
              final count = _controller.unreadCount;
              if (count == 0) return const SizedBox.shrink();
              return GestureDetector(
                onTap: _controller.markAllRead,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                        color: Colors.white.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(3.r),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Text(
                          '$count',
                          style: TextStyle(
                            color: colors.sellerOrange,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        'تعليم الكل',
                        style:
                            AppTextStyle.s11_w500(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, AppColors colors) {
    return RefreshIndicator(
      onRefresh: _controller.refresh,
      color: colors.sellerOrange,
      child: Column(
        children: [
          SizedBox(height: 14.h),
          BlocBuilder<GenericBloc<NotificationFilter>,
              GenericState<NotificationFilter>>(
            bloc: _controller.filterCubit,
            builder: (_, filterState) {
              return AppFilterChipList<NotificationFilter>(
                items: const [
                  (NotificationFilter.all, 'الكل'),
                  (NotificationFilter.unread, 'غير مقروء'),
                  (NotificationFilter.orders, 'الطلبات'),
                  (NotificationFilter.stock, 'المخزون'),
                ],
                selected: filterState.data,
                onSelected: _controller.onFilterChanged,
                activeColor: colors.sellerOrange,
              );
            },
          ),
          SizedBox(height: 12.h),
          Expanded(
            child: BlocBuilder<GenericBloc<List<NotificationEntity>>,
                GenericState<List<NotificationEntity>>>(
              bloc: _controller.notificationsCubit,
              builder: (_, listState) {
                final items = listState.data;
                if (items.isEmpty) {
                  return _EmptyNotifications(colors: colors);
                }
                final grouped = _groupByDate(items);
                return ListView.builder(
                  padding: EdgeInsets.only(bottom: 24.h),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: grouped.length,
                  itemBuilder: (_, i) {
                    final entry = grouped[i];
                    if (entry is _DateHeader) {
                      return _DateHeaderWidget(label: entry.label);
                    }
                    final notif = entry as NotificationEntity;
                    return NotificationCardWidget(
                      notification: notif,
                      onTap: () => _controller.markRead(notif.id),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Object> _groupByDate(List<NotificationEntity> items) {
    final result = <Object>[];
    String? lastLabel;
    for (final item in items) {
      final label = _dayLabel(item.createdAt);
      if (label != lastLabel) {
        result.add(_DateHeader(label));
        lastLabel = label;
      }
      result.add(item);
    }
    return result;
  }

  String _dayLabel(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(dt.year, dt.month, dt.day);
    final diff = today.difference(date).inDays;
    if (diff == 0) return 'اليوم';
    if (diff == 1) return 'أمس';
    if (diff < 7) return 'منذ $diff أيام';
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}

class _DateHeader {
  final String label;
  const _DateHeader(this.label);
}

class _DateHeaderWidget extends StatelessWidget {
  const _DateHeaderWidget({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 6.h),
      child: Row(
        children: [
          Text(
            label,
            style: AppTextStyle.s12_w600(color: colors.subTextGreyColor),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Divider(
              height: 1,
              color: colors.greyWhite,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications({required this.colors});

  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80.r,
            height: 80.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.sellerOrange.withValues(alpha: 0.1),
            ),
            child: Icon(
              Icons.notifications_off_rounded,
              color: colors.sellerOrange.withValues(alpha: 0.5),
              size: 36.r,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'لا توجد إشعارات',
            style: AppTextStyle.s16_w700(color: colors.textGreyColor),
          ),
          SizedBox(height: 6.h),
          Text(
            'ستظهر هنا إشعاراتك عند وصولها',
            style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
          ),
        ],
      ),
    );
  }
}
