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
        backgroundColor: colors.background,
        body: Stack(
          children: [
            // Subtle gradient backdrop
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      colors.primary.withValues(alpha: 0.09),
                      colors.background,
                    ],
                    stops: const [0.0, 0.55],
                  ),
                ),
              ),
            ),
            // Top-right decorative circle
            Positioned(
              top: -80.r,
              right: -80.r,
              child: Container(
                width: 220.r,
                height: 220.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.primary.withValues(alpha: 0.06),
                ),
              ),
            ),
            // Bottom-left decorative circle
            Positioned(
              bottom: -60.r,
              left: -60.r,
              child: Container(
                width: 180.r,
                height: 180.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.secondary.withValues(alpha: 0.06),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Spacer(),

                    // Triple-ring icon — outer glow, mid ring, gradient core
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 150.r,
                          height: 150.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colors.primary.withValues(alpha: 0.06),
                          ),
                        ),
                        Container(
                          width: 116.r,
                          height: 116.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colors.primary.withValues(alpha: 0.10),
                          ),
                        ),
                        Container(
                          width: 84.r,
                          height: 84.r,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [colors.primary, colors.primaryLight],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: colors.primary.withValues(alpha: 0.35),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.hourglass_top_rounded,
                            color: Colors.white,
                            size: 40.r,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 36.h),

                    Text(
                      t.sellerPendingTitle,
                      style: AppTextStyle.s24_w700(color: colors.textColor),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 10.h),

                    Text(
                      t.sellerPendingSubtitle,
                      style: AppTextStyle.s16_w500(color: colors.primary),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 28.h),

                    // Info card
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: colors.primary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: colors.primary.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 36.r,
                            height: 36.r,
                            decoration: BoxDecoration(
                              color: colors.primary.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.info_outline_rounded,
                              color: colors.primary,
                              size: 20.r,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              t.sellerPendingInfo,
                              style: AppTextStyle.s13_w400(
                                      color: colors.subTextGreyColor)
                                  .copyWith(height: 1.5),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Continue button with glow shadow
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.r),
                        boxShadow: [
                          BoxShadow(
                            color: colors.primary.withValues(alpha: 0.35),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: AppTextButton.maxPrimary(
                        text: t.sellerPendingAction,
                        onPressed: () => controller.onContinue(context),
                      ),
                    ),

                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
