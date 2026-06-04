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
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (_, __) async =>
                _controller.navigateBack(currentPage),
            child: Scaffold(
              backgroundColor: colors.white,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 48.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _controller.skip,
                      style: TextButton.styleFrom(
                        foregroundColor: colors.primary,
                        backgroundColor: Colors.transparent,
                      ),
                      child: Text(
                        Translate.s.skip,
                        style: AppTextStyle.s14_w500(color: colors.primary),
                      ),
                    ),
                  ),
                  Gaps.vGap15,
                  Expanded(
                    child: PageView.builder(
                      controller: _controller.pageController,
                      onPageChanged: _controller.onPageChanged,
                      itemCount: OnboardingPageController.slideCount,
                      itemBuilder: (_, index) =>
                          OnboardingSlideWidget(slideIndex: index),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 28.w),
                    child: SlideTextWidget(
                      currentPage: currentPage,
                      colors: colors,
                    ),
                  ),
                  Gaps.vGap32,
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
                          isLast: currentPage ==
                              OnboardingPageController.slideCount - 1,
                          primaryColor: colors.primary,
                          onPressed: () =>
                              _controller.navigateNext(currentPage),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
