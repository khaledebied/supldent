part of 'buyer_success_page_imports.dart';

@RoutePage()
class BuyerSuccessPage extends StatelessWidget {
  const BuyerSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final t = Translate.s;
    const controller = BuyerSuccessPageController();

    return Scaffold(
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
                  color: colors.green.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 80.r,
                    height: 80.r,
                    decoration: BoxDecoration(
                      color: colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check_rounded,
                        color: Colors.white, size: 44.r),
                  ),
                ),
              ),

              SizedBox(height: 32.h),

              Text(
                t.buyerSuccessTitle,
                style: AppTextStyle.s26_w700(color: colors.textColor),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 16.h),

              Text(
                t.buyerSuccessSubtitle,
                style: AppTextStyle.s14_w400(color: colors.subTextGreyColor)
                    .copyWith(height: 1.5),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              AppTextButton.maxPrimary(
                text: t.buyerSuccessAction,
                onPressed: () => controller.onContinue(context),
              ),

              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}
