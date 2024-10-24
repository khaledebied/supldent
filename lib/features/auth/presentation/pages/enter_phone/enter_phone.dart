part of 'enter_phone_imports.dart';

@RoutePage(
  name: 'EnterPhoneRoute',
)
class EnterPhone extends StatefulWidget {
  const EnterPhone({super.key});

  @override
  State<EnterPhone> createState() => _EnterPhoneState();
}

class _EnterPhoneState extends State<EnterPhone> {
  EnterPhoneController controller = EnterPhoneController();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (canPop) =>SystemNavigator.pop(),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: context.colors.background,
          body: SafeArea(
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width,
              child: Stack(
                children: [
                  Positioned(
                      top: 0,
                      right: 0,
                      child: Image.asset(Res.loginBGHeader, scale: 2)),
                  Positioned(
                      bottom: 0,
                      left: 0,
                      child: Image.asset(Res.loginBGFooter, scale: 2)),
                  ListView(
                    padding: const EdgeInsetsDirectional.only(
                        start: 25, end: 25, top: 60, bottom: 10),
                    children: [
                      const EnterPhoneHeaderWidget(),
                      Gaps.vGap50,
                      const CustomFieldHeaderText(title: "أدخل رقم الجوال"),
                      EnterPhoneFormWidget(controller: controller),
                      Gaps.vGap20,
                      LoadingButton(
                          title: "ابدأ",
                          btnKey: controller.btnKey,
                          onTap: () => controller.onEnterPhone(context)),
                      Gaps.vGap20,
                      GestureDetector(
                        onTap: () {},
                        child: Text("دخول كضيف",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.s13_w500(color: context.colors.secondary),),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
