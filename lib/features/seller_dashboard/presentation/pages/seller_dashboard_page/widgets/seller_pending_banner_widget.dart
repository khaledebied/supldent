part of 'seller_dashboard_page_widgets_imports.dart';

class SellerPendingBannerWidget extends StatelessWidget {
  const SellerPendingBannerWidget({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colors.sellerPendingBannerStart, colors.sellerDeepOrange],
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: SafeArea(
          bottom: false,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white.withValues(alpha: 0.7),
                size: 14.r,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'حسابك قيد المراجعة',
                      style: AppTextStyle.s14_w700(color: Colors.white),
                      textAlign: TextAlign.end,
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'بنراجع مستنداتك خلال ٢٤ ساعة — اضغط هنا للمتابعة',
                      style: AppTextStyle.s12_w400(
                          color: Colors.white.withValues(alpha: 0.9)),
                      textAlign: TextAlign.end,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.hourglass_top_rounded,
                  color: Colors.white,
                  size: 20.r,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
