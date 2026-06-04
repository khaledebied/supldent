part of 'seller_pending_page_imports.dart';

@RoutePage()
class SellerPendingPage extends StatelessWidget {
  const SellerPendingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final t = Translate.s;
    const controller = SellerPendingPageController();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {},
      child: Scaffold(
        backgroundColor: colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 28.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(),

                Container(
                  width: 110.r,
                  height: 110.r,
                  decoration: BoxDecoration(
                    color: colors.secondary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 80.r,
                      height: 80.r,
                      decoration: BoxDecoration(
                        color: colors.secondary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.hourglass_top_rounded,
                        color: Colors.white,
                        size: 40.r,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 32.h),

                Text(
                  t.sellerPendingTitle,
                  style: AppTextStyle.s26_w700(color: colors.textColor),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 12.h),

                Text(
                  t.sellerPendingSubtitle,
                  style: AppTextStyle.s16_w500(color: colors.primary),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 24.h),

                Container(
                  padding: EdgeInsets.all(20.r),
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                        color: colors.primary.withValues(alpha: 0.15)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline_rounded,
                          color: colors.primary, size: 22.r),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          t.sellerPendingInfo,
                          style: AppTextStyle.s12_w400(
                                  color: colors.subTextGreyColor)
                              .copyWith(height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                AppTextButton.maxPrimary(
                  text: t.sellerPendingAction,
                  onPressed: () => controller.onContinue(context),
                ),

                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
