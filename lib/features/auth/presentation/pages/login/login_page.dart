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
          backgroundColor: colors.background,
          body: Stack(
            children: [
              // Subtle gradient backdrop — same as role selection
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        colors.primary.withValues(alpha: 0.1),
                        colors.background,
                      ],
                      stops: const [0.0, 0.45],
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
              // Content
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 28.w),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height -
                          MediaQuery.of(context).padding.top -
                          MediaQuery.of(context).padding.bottom,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 48.h),

                          // Logo in a white rounded card
                          Container(
                            width: 76.r,
                            height: 76.r,
                            decoration: BoxDecoration(
                              color: colors.white,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.primary.withValues(alpha: 0.15),
                                  blurRadius: 18,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20.r),
                              child: Padding(
                                padding: EdgeInsets.all(12.r),
                                child: Image.asset(Res.removeBgLogo),
                              ),
                            ),
                          ),

                          SizedBox(height: 20.h),

                          Text(
                            t.loginWelcomeTitle,
                            style:
                                AppTextStyle.s22_w700(color: colors.textColor),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 8.h),

                          Text(
                            t.loginWelcomeSubtitle,
                            style: AppTextStyle.s14_w400(
                                color: colors.subTextGreyColor),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 40.h),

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
                                        : () =>
                                            _controller.cubit.signInWithGoogle(),
                                    icon: const GoogleIconWidget(),
                                    backgroundColor: colors.white,
                                    textColor: colors.textColor,
                                    borderColor: colors.disableGray,
                                  ),
                                  SizedBox(height: 14.h),
                                  SocialLoginButtonWidget(
                                    label: t.loginWithApple,
                                    isLoading: isLoading,
                                    onPressed: isLoading
                                        ? null
                                        : () =>
                                            _controller.cubit.signInWithApple(),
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

                          SizedBox(height: 28.h),

                          OrDividerWidget(label: t.loginOr, colors: colors),

                          SizedBox(height: 20.h),

                          AppTextButton.maxCustom(
                            text: t.loginContinueAsGuest,
                            bgColor: colors.primary.withValues(alpha: 0.07),
                            txtColor: colors.primary,
                            onPressed: () =>
                                _controller.continueAsGuest(context),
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
            ],
          ),
        ),
      ),
    );
  }
}
