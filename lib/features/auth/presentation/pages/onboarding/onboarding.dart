part of 'onboarding_imports.dart';

@RoutePage(
  name: 'OnboardingRoute',
)
class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  OnboardingController onboardingController = OnboardingController();

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlurredBackground(
        child: Stack(
          alignment: Alignment.center,
          children: [
            PositionedDirectional(
              start: 0,
              top: 1,
              bottom: 1,
              child: SvgPicture.asset(Res.helal),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.r),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {},
                        child: Text("skip",
                            style: AppTextStyle.s16_w500(
                                color: context.colors.primary)),
                      ),
                      InkWell(
                          onTap: () {},
                          child: Text(lang.toUpperCase(),
                              style: AppTextStyle.s16_w500(
                                  color: context.colors.primary))),
                    ],
                  ),
                  Expanded(
                    child: PageView(
                      controller: onboardingController.pageController,
                      children: [
                        const OnboardingFirstPage(),
                        OnboardingSecondPage(controller: onboardingController),
                      ],
                      onPageChanged: (index) {},
                    ),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(
                  //     horizontal: 30,
                  //   ),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       RotatedBox(
                  //         quarterTurns: isLastPage ? 90 : 0,
                  //         child: _pageIndicator(),
                  //       ),
                  //       _nextButton(
                  //         onTap: () => _nextButtonController(
                  //           context: context,
                  //           isLastPage: isLastPage,
                  //         ),
                  //         isLastPage: isLastPage,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
