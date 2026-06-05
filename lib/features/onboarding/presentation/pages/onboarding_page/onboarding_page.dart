part of 'onboarding_page_imports.dart';

@RoutePage()
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final OnboardingPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingPageController()..init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return BlocProvider.value(
      value: _controller.cubit,
      child: BlocConsumer<OnboardingCubit, GenericState<OnboardingState>>(
        listener: (context, state) {
          final page = state.data.currentPage;
          if (_controller.pageController.hasClients &&
              _controller.pageController.page?.round() != page) {
            _controller.pageController.jumpToPage(page);
          }
          if (state.data.completed) {
            _controller.onComplete(context);
          }
        },
        builder: (context, state) {
          final currentPage = state.data.currentPage;
          final isLast =
              currentPage == OnboardingPageController.slideCount - 1;

          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (_, __) async =>
                _controller.navigateBack(currentPage),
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
                            colors.primary.withValues(alpha: 0.07),
                            colors.background,
                          ],
                          stops: const [0.0, 0.5],
                        ),
                      ),
                    ),
                  ),
                  // Top-right decorative circle
                  Positioned(
                    top: -70.r,
                    right: -70.r,
                    child: Container(
                      width: 200.r,
                      height: 200.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.primary.withValues(alpha: 0.05),
                      ),
                    ),
                  ),
                  // Bottom-left decorative circle
                  Positioned(
                    bottom: -50.r,
                    left: -50.r,
                    child: Container(
                      width: 160.r,
                      height: 160.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.secondary.withValues(alpha: 0.05),
                      ),
                    ),
                  ),
                  // Main content
                  SafeArea(
                    child: Column(
                      children: [
                        // Header row
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 8.h),
                          child: Row(
                            children: [
                              // Slide counter pill
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12.w, vertical: 6.h),
                                decoration: BoxDecoration(
                                  color: colors.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: Text(
                                  '${currentPage + 1} / ${OnboardingPageController.slideCount}',
                                  style: AppTextStyle.s12_w600(
                                      color: colors.primary),
                                ),
                              ),
                              const Spacer(),
                              // Skip button
                              AppTextButton.minCustom(
                                text: Translate.s.skip,
                                bgColor: Colors.transparent,
                                txtColor: colors.primary,
                                onPressed: _controller.skip,
                                maxHeight: 36,
                              ),
                            ],
                          ),
                        ),
                        // Illustration area
                        Expanded(
                          child: PageView.builder(
                            controller: _controller.pageController,
                            onPageChanged: _controller.onPageChanged,
                            itemCount: OnboardingPageController.slideCount,
                            itemBuilder: (_, index) =>
                                OnboardingSlideWidget(slideIndex: index),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        // Animated slide text
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 28.w),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 350),
                            switchInCurve: Curves.easeOut,
                            switchOutCurve: Curves.easeIn,
                            transitionBuilder: (child, animation) =>
                                FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.15),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            ),
                            child: SlideTextWidget(
                              key: ValueKey(currentPage),
                              currentPage: currentPage,
                              colors: colors,
                            ),
                          ),
                        ),
                        SizedBox(height: 32.h),
                        // Bottom nav: dots + button
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 28.w),
                          child: Row(
                            children: [
                              Expanded(
                                child: DotIndicatorWidget(
                                  count: OnboardingPageController.slideCount,
                                  currentIndex: currentPage,
                                  accentColor: colors.primary,
                                  onTap: _controller.onPageChanged,
                                ),
                              ),
                              CircleNextButtonWidget(
                                isLast: isLast,
                                primaryColor: colors.primary,
                                onPressed: () =>
                                    _controller.navigateNext(currentPage),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 36.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
