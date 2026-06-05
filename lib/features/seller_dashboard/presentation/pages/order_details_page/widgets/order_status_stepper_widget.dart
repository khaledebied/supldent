part of 'order_details_page_widgets_imports.dart';

class OrderStatusStepperWidget extends StatelessWidget {
  const OrderStatusStepperWidget({
    super.key,
    required this.status,
    required this.statusColor,
    required this.statusTimestamps,
  });

  final OrderStatus status;
  final Color statusColor;
  final Map<OrderStatus, DateTime> statusTimestamps;

  static const _steps = [
    (OrderStatus.newOrder,   'جديد',          'تم استلام الطلب',         Icons.receipt_long_outlined),
    (OrderStatus.confirmed,  'مؤكد',          'تم تأكيد الطلب',          Icons.check_circle_outline),
    (OrderStatus.processing, 'قيد التجهيز',   'يجري تجهيز الطلب الآن',  Icons.inventory_2_outlined),
    (OrderStatus.shipped,    'مشحون',         'الطلب في الطريق إليك',    Icons.local_shipping_outlined),
    (OrderStatus.delivered,  'مُسلَّم',        'تم التسليم بنجاح',        Icons.where_to_vote_outlined),
  ];

  int get _currentIndex {
    if (status == OrderStatus.cancelled) return -1;
    return _steps.indexWhere((s) => s.$1 == status);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final currentIndex = _currentIndex;

    if (status == OrderStatus.cancelled) {
      return _buildCancelledCard(colors);
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4.w,
                height: 18.h,
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(width: 10.w),
              Text('مسار الطلب',
                  style: AppTextStyle.s15_w400(color: colors.textColor)),
              const Spacer(),
              Text(
                '${currentIndex + 1} / ${_steps.length}',
                style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4.r),
            child: LinearProgressIndicator(
              value: (currentIndex + 1) / _steps.length,
              backgroundColor: colors.greyWhite,
              color: statusColor,
              minHeight: 4.h,
            ),
          ),
          SizedBox(height: 20.h),
          // Vertical timeline
          ...List.generate(_steps.length, (i) {
            final (stepStatus, label, subtitle, icon) = _steps[i];
            final isDone = i < currentIndex;
            final isCurrent = i == currentIndex;
            final isLast = i == _steps.length - 1;
            final timestamp = statusTimestamps[stepStatus];
            return _buildTimelineRow(
                colors, label, subtitle, icon, isDone, isCurrent, isLast,
                timestamp);
          }),
        ],
      ),
    );
  }

  Widget _buildTimelineRow(
    AppColors colors,
    String label,
    String subtitle,
    IconData icon,
    bool isDone,
    bool isCurrent,
    bool isLast,
    DateTime? timestamp,
  ) {
    Color nodeColor;
    Color iconColor;

    if (isDone) {
      nodeColor = colors.tealColor;
      iconColor = colors.white;
    } else if (isCurrent) {
      nodeColor = statusColor;
      iconColor = colors.white;
    } else {
      nodeColor = colors.greyWhite;
      iconColor = colors.disableGray;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left: node + connector line
          SizedBox(
            width: 40.w,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: isCurrent ? 40.r : 32.r,
                  height: isCurrent ? 40.r : 32.r,
                  decoration: BoxDecoration(
                    color: nodeColor,
                    shape: BoxShape.circle,
                    boxShadow: isCurrent
                        ? [
                            BoxShadow(
                              color: statusColor.withValues(alpha: 0.4),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    isDone ? Icons.check_rounded : icon,
                    color: iconColor,
                    size: isCurrent ? 20.r : 16.r,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2.w,
                      margin: EdgeInsets.symmetric(vertical: 4.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: isDone
                              ? [colors.tealColor, colors.tealColor.withValues(alpha: 0.3)]
                              : [colors.greyWhite, colors.greyWhite],
                        ),
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: 14.w),
          // Right: text content
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20.h, top: 4.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: isCurrent
                        ? AppTextStyle.s14_w700(color: statusColor)
                        : isDone
                            ? AppTextStyle.s13_w500(color: colors.tealColor)
                            : AppTextStyle.s13_w400(color: colors.disableGray),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: AppTextStyle.s11_w400(
                      color: (isDone || isCurrent)
                          ? colors.subTextGreyColor
                          : colors.disableGray,
                    ),
                  ),
                  if (timestamp != null) ...[
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 11.r,
                          color: isDone
                              ? colors.tealColor.withValues(alpha: 0.7)
                              : statusColor.withValues(alpha: 0.7),
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          _formatTimestamp(timestamp),
                          style: AppTextStyle.s10_w500(
                            color: isDone
                                ? colors.tealColor.withValues(alpha: 0.8)
                                : statusColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          // Checkmark badge for done
          if (isDone)
            Padding(
              padding: EdgeInsets.only(top: 6.h),
              child: Icon(Icons.done_all_rounded,
                  color: colors.tealColor, size: 16.r),
            ),
          if (isCurrent)
            Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Text('الآن',
                  style: AppTextStyle.s10_w500(color: statusColor)),
            ),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '${dt.day}/${dt.month}/${dt.year}  $h:$m';
  }

  Widget _buildCancelledCard(AppColors colors) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
            color: colors.dangerColor.withValues(alpha: 0.25), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: colors.dangerColor.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52.r,
            height: 52.r,
            decoration: BoxDecoration(
              color: colors.dangerColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.cancel_rounded,
                color: colors.dangerColor, size: 28.r),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('تم إلغاء الطلب',
                    style: AppTextStyle.s15_w400(color: colors.dangerColor)),
                SizedBox(height: 4.h),
                Text('لا يمكن استئناف هذا الطلب',
                    style: AppTextStyle.s12_w400(
                        color: colors.subTextGreyColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
