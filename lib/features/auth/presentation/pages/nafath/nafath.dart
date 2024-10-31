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
                    InkWell(
                        onTap: () {
                          Navigator.of(context).push( MaterialPageRoute(builder: (context) => PinCodeRegister(
                            phone: widget.phone,
                            isPolitician: widget.isPolitician,
                            fromRegister: true
                          )));
                        },
                        child: const NafathHeaderImage()),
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
