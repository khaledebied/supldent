part of 'onboarding_imports.dart';

@RoutePage(name: 'OnboardingRoute')
class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  OnboardingController onboardingController = OnboardingController();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (canPop) {
        SystemNavigator.pop();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<GenericBloc<int>, GenericState<int>>(
          bloc: onboardingController.currentPage,
          builder: (context, state) {
            return BlurredBackground(
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Stack(
                  alignment: AlignmentDirectional.centerStart,
                  children: [
                    Positioned(
                      right: 0,
                      top: 1,
                      bottom: 1,
                      child: SvgPicture.asset(Res.helal, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                          start: 20, end: 20, top: 20, bottom: 10),
                      child: SafeArea(
                        child: Column(
                          children: [
                            OnboardingHeaderButtonsWidget(
                                controller: onboardingController),
                            Flexible(
                              child: PageView(
                                physics: const NeverScrollableScrollPhysics(),
                                controller: onboardingController.pageController,
                                children: [
                                  const OnboardingFirstPage(),
                                  OnboardingSecondPage(
                                      controller: onboardingController),
                                ],
                                onPageChanged: (index) {
                                  onboardingController.currentPage
                                      .onUpdateData(index);
                                },
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                RotatedBox(
                                  quarterTurns: state.data == 1 ? 90 : 0,
                                  child: const PageIndicatorWidget(),
                                ),
                                OnboardingFooterButtonsWidget(
                                  onTap: () =>
                                      onboardingController.nextPage(context),
                                  isLastPage: state.data == 1,
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
