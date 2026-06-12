part of 'buyer_home_page_widgets_imports.dart';

class ComingSoonTabWidget extends StatelessWidget {
  final IconData icon;
  final String label;

  const ComingSoonTabWidget({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: colors.tealColor, size: 48.r),
          SizedBox(height: 12.h),
          Text(
            '$label — قريباً',
            style: AppTextStyle.s16_w700(color: colors.textColor),
          ),
        ],
      ),
    );
  }
}
