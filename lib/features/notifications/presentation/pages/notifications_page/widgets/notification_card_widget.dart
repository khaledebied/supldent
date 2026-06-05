part of 'notifications_page_widgets_imports.dart';

class NotificationCardWidget extends StatelessWidget {
  const NotificationCardWidget({
    super.key,
    required this.notification,
    this.onTap,
    this.onMarkRead,
  });

  final NotificationEntity notification;
  final VoidCallback? onTap;
  final VoidCallback? onMarkRead;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final config = _typeConfig(notification.type, colors);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: notification.isRead
              ? colors.white
              : config.bgColor.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: notification.isRead
                ? colors.greyWhite
                : config.bgColor.withValues(alpha: 0.25),
            width: notification.isRead ? 1 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(14.r),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TypeIconCircle(config: config, isRead: notification.isRead),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: AppTextStyle.s14_w700(
                              color: notification.isRead
                                  ? colors.textColor
                                  : colors.textColor,
                            ),
                          ),
                        ),
                        if (!notification.isRead) _UnreadDot(color: config.bgColor),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      notification.body,
                      style: AppTextStyle.s12_w400(color: colors.textGreyColor).copyWith(
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        _TypeBadge(label: config.label, color: config.bgColor),
                        const Spacer(),
                        if (notification.orderId != null)
                          _OrderIdChip(
                            orderId: notification.orderId!,
                            colors: colors,
                          ),
                        SizedBox(width: 8.w),
                        Text(
                          _formatTime(notification.createdAt),
                          style: AppTextStyle.s11_w400(
                              color: colors.subTextGreyColor),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'الآن';
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    if (diff.inDays == 1) return 'أمس';
    if (diff.inDays < 7) return 'منذ ${diff.inDays} أيام';
    return '${dt.day}/${dt.month}/${dt.year}';
  }

  _NotificationTypeConfig _typeConfig(NotificationType type, AppColors colors) {
    switch (type) {
      case NotificationType.newOrder:
        return _NotificationTypeConfig(
          icon: Icons.shopping_bag_rounded,
          bgColor: colors.sellerOrange,
          label: 'طلب جديد',
        );
      case NotificationType.orderConfirmed:
        return _NotificationTypeConfig(
          icon: Icons.check_circle_rounded,
          bgColor: colors.orderStatusConfirmed,
          label: 'تم التأكيد',
        );
      case NotificationType.orderShipped:
        return _NotificationTypeConfig(
          icon: Icons.local_shipping_rounded,
          bgColor: colors.orderStatusShipped,
          label: 'تم الشحن',
        );
      case NotificationType.orderDelivered:
        return _NotificationTypeConfig(
          icon: Icons.done_all_rounded,
          bgColor: colors.snackBarGreenSuccess,
          label: 'تم التسليم',
        );
      case NotificationType.orderCancelled:
        return _NotificationTypeConfig(
          icon: Icons.cancel_rounded,
          bgColor: colors.snackBarRedError,
          label: 'ملغي',
        );
      case NotificationType.lowStock:
        return _NotificationTypeConfig(
          icon: Icons.inventory_2_rounded,
          bgColor: colors.snackBarYellowAlert,
          label: 'مخزون منخفض',
        );
      case NotificationType.payment:
        return _NotificationTypeConfig(
          icon: Icons.payments_rounded,
          bgColor: colors.tealColor,
          label: 'دفعة',
        );
      case NotificationType.system:
        return _NotificationTypeConfig(
          icon: Icons.info_rounded,
          bgColor: colors.primary,
          label: 'النظام',
        );
    }
  }
}

class _NotificationTypeConfig {
  final IconData icon;
  final Color bgColor;
  final String label;

  const _NotificationTypeConfig({
    required this.icon,
    required this.bgColor,
    required this.label,
  });
}

class _TypeIconCircle extends StatelessWidget {
  const _TypeIconCircle({required this.config, required this.isRead});

  final _NotificationTypeConfig config;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46.r,
      height: 46.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: config.bgColor.withValues(alpha: isRead ? 0.12 : 0.18),
        border: Border.all(
          color: config.bgColor.withValues(alpha: isRead ? 0.2 : 0.4),
          width: 1.5,
        ),
      ),
      child: Icon(
        config.icon,
        color: config.bgColor,
        size: 22.r,
      ),
    );
  }
}

class _UnreadDot extends StatelessWidget {
  const _UnreadDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8.r,
      height: 8.r,
      margin: EdgeInsets.only(right: 4.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _OrderIdChip extends StatelessWidget {
  const _OrderIdChip({required this.orderId, required this.colors});

  final String orderId;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: colors.greyWhite,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        orderId,
        style: AppTextStyle.s10_w500(color: colors.textGreyColor),
      ),
    );
  }
}
