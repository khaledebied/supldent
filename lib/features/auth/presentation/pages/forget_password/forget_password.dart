part of 'forget_password_imports.dart';

@RoutePage(name: "ForgetPasswordRoute")
class ForgetPassword extends StatefulWidget {
  final String phone;

  const ForgetPassword({super.key, required this.phone});

  @override
  State<StatefulWidget> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final ForgetPasswordController controller = ForgetPasswordController();

  @override
  void initState() {
    controller.phone = widget.phone;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffoldWidget(
        child: SafeArea(
            child: BlocBuilder<GenericBloc<int>, GenericState<int>>(
      bloc: controller.currentPageCubit,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomBackButtonWidget(
                onTap: () => controller.previousPage(context)),
             Gaps.vGap20,
            if (state.data == 0 || state.data == 1)
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.r),
                  child: Text("نسيت الرمز السري؟",
                      style:
                          AppTextStyle.s24_w700(color: context.colors.primary),
                      textAlign: TextAlign.start)),
            Gaps.vGap40,
            Flexible(
              child: PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: controller.pageController,
                onPageChanged: (page) =>
                    controller.currentPageCubit.onUpdateData(page),
                children: [
                  ForgetPhonePage(
                    pageController: controller,
                  ),
                  ForgetIdPage(
                    pageController: controller,
                  ),
                  ForgetOtp(
                    pageController: controller,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    )));
  }
}
