part of 'login_page_imports.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  final UserRole role;

  const LoginPage({super.key, required this.role});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final LoginPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = LoginPageController()..init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final t = Translate.s;

    return BlocProvider.value(
      value: _controller.cubit,
      child: BlocListener<LoginCubit, BaseState<void>>(
        listener: (context, state) {
          if (state.isSuccess) {
            _controller.onLoginSuccess(context, widget.role);
          }
          if (state.isFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error?.message ?? t.something_went_wrong),
                backgroundColor: AppColors.of(context).snackBarRedError,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 28.w),
              child: SizedBox(
                height: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 48.h),

                    Image.asset(Res.removeBgLogo, width: 140.w),

                    SizedBox(height: 28.h),

                    Text(
                      t.loginWelcomeTitle,
                      style: AppTextStyle.s24_w700(color: colors.textColor),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      t.loginWelcomeSubtitle,
                      style: AppTextStyle.s14_w400(
                          color: colors.subTextGreyColor),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 48.h),

                    BlocBuilder<LoginCubit, BaseState<void>>(
                      builder: (context, state) {
                        final isLoading = state.isLoading;
                        return Column(
                          children: [
                            SocialLoginButtonWidget(
                              label: t.loginWithGoogle,
                              isLoading: isLoading,
                              onPressed: isLoading
                                  ? null
                                  : () => _controller.cubit.signInWithGoogle(),
                              icon: const GoogleIconWidget(),
                              backgroundColor: colors.white,
                              textColor: colors.textColor,
                              borderColor: colors.disableGray,
                            ),
                            SizedBox(height: 16.h),
                            SocialLoginButtonWidget(
                              label: t.loginWithApple,
                              isLoading: isLoading,
                              onPressed: isLoading
                                  ? null
                                  : () => _controller.cubit.signInWithApple(),
                              icon: SvgPicture.asset(
                                Res.apple,
                                width: 22.r,
                                height: 22.r,
                                colorFilter: const ColorFilter.mode(
                                    Colors.white, BlendMode.srcIn),
                              ),
                              backgroundColor: const Color(0xFF1C1C1E),
                              textColor: Colors.white,
                              borderColor: Colors.transparent,
                            ),
                          ],
                        );
                      },
                    ),

                    SizedBox(height: 32.h),

                    OrDividerWidget(label: t.loginOr, colors: colors),

                    SizedBox(height: 24.h),

                    SizedBox(
                      width: double.infinity,
                      height: 45.h,
                      child: TextButton(
                        onPressed: () =>
                            _controller.continueAsGuest(context),
                        style: TextButton.styleFrom(
                          foregroundColor: colors.primary,
                          backgroundColor:
                              colors.primary.withValues(alpha: 0.06),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        child: Text(
                          t.loginContinueAsGuest,
                          style: AppTextStyle.s16_w500(color: colors.primary),
                        ),
                      ),
                    ),

                    const Spacer(),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Text(
                        t.loginTerms,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.s12_w400(
                            color: colors.subTextGreyColor),
                      ),
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
