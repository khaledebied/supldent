part of 'buyer_home_page_widgets_imports.dart';

class SectionHeaderWidget extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onActionTap;

  const SectionHeaderWidget({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          // Gradient accent bar
          Container(
            width: 4.w,
            height: 22.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.tealColor],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(3.r),
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            title,
            style: AppTextStyle.s16_w700(color: colors.textColor),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onActionTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: colors.tealColor.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    actionLabel,
                    style: AppTextStyle.s11_w500(color: colors.tealColor),
                  ),
                  SizedBox(width: 3.w),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: colors.tealColor,
                    size: 9.r,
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
