part of 'enter_phone_imports.dart';

@RoutePage(name: 'EnterPhoneRoute')
class EnterPhone extends StatefulWidget {
  final bool? isWaitingList;
  final bool? isForceUpdate;

  const EnterPhone(
      {super.key, this.isWaitingList = false, this.isForceUpdate = false});

  @override
  State<EnterPhone> createState() => _EnterPhoneState();
}

class _EnterPhoneState extends State<EnterPhone> {
  EnterPhoneController controller = EnterPhoneController();

  @override
  void initState() {
    if(widget.isWaitingList==true){
      controller.fromWaitingListSheet(context);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        onPopInvoked: (canPop) => SystemNavigator.pop(),
        child: AuthScaffoldWidget(
            child: ListView(
          padding: const EdgeInsetsDirectional.only(
              start: 25, end: 25, bottom: 10, top: 100),
          children: [
            const EnterPhoneHeaderWidget(),
            Gaps.vGap50,
            CustomFieldHeaderText(
                title: Translate.of(context).enterPhoneNumber),
            EnterPhoneFormWidget(controller: controller),
            Gaps.vGap20,
            LoadingButton(
                margin: EdgeInsets.zero,
                title: Translate.of(context).start,
                btnKey: controller.btnKey,
                onTap: () => controller.onEnterPhone(context)),
            Gaps.vGap20,
            GestureDetector(
              onTap: ()=>AutoRouter.of(context).push(HomeRoute(index: 0)),
              child: Text(
                Translate.of(context).enterAsGuest,
                textAlign: TextAlign.center,
                style: AppTextStyle.s13_w500(color: context.colors.secondary),
              ),
            )
          ],
        )));
  }
}
