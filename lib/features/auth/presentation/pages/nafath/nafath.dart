part of 'nafath_imports.dart';

@RoutePage(name: 'NafathRoute')
class Nafath extends StatefulWidget {
  final String phone;
  final String code;
  final bool isPolitician;
  const Nafath({super.key, required this.phone, required this.code, required this.isPolitician});

  @override
  State<Nafath> createState() => _NafathState();
}

class _NafathState extends State<Nafath> {
  NafathController controller = NafathController();

  @override
  void initState() {
    controller.showSuccessNafathSheet(context, widget.isPolitician, widget.phone);
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return AuthScaffoldWidget(
        showLoginBGHeader: false,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBackButtonWidget(onTap: () => AutoRouter.of(context).pop()),
              Flexible(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  children: [
                    Gaps.vGap(80),
                    const NafathHeaderImage(),
                    Gaps.vGap50,
                    const NafathTitleTextWidget(),
                    Gaps.vGap16,
                    const NafathSubTitleWidget(),
                    Gaps.vGap50,
                    const NafathNumberWidget()
                  ],
                ),
              ),
              const NafathPlatformWidget()
            ],
          ),
        ));
  }
}
