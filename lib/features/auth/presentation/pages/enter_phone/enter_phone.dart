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
        onPopInvoked: (canPop) => SystemNavigator.pop(),
        child: AuthScaffoldWidget(
            child: ListView(
          padding: const EdgeInsetsDirectional.only(
              start: 25, end: 25, bottom: 10,top: 100),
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
              onTap: () => AutoRouter.of(context).push(HomeRoute(index: 1)),
              child: Text(
                "دخول كضيف",
                textAlign: TextAlign.center,
                style: AppTextStyle.s13_w500(color: context.colors.secondary),
              ),
            )
          ],
        )));
  }
}
