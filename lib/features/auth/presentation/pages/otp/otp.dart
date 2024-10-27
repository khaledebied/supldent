part of 'otp_imports.dart';

@RoutePage(name: "OtpRoute")
class Otp extends StatefulWidget {
  final String phone;
  final bool fromLogin;

  const Otp({super.key, required this.phone, required this.fromLogin});

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  OtpController controller = OtpController();
  @override
  Widget build(BuildContext context) {
    return AuthScaffoldWidget(
        child: ListView(
      children: [
        IconButton(
            alignment: AlignmentDirectional.topStart,
            onPressed: () {
              AutoRouter.of(context).push(const EnterPhoneRoute());
            },
            icon:
                Icon(Icons.arrow_back, size: 30, color: context.colors.primary)),
        Gaps.vGap50,
        OtpHeaderWidget(phone: widget.phone),
        Gaps.vGap32,
        OtpPinFields(controller: controller),
        Gaps.vGap32,
        GestureDetector(
          onTap: () {},
          child: Text(
            "أرسل الكود",
            textAlign: TextAlign.center,
            style: AppTextStyle.s13_w500(color: context.colors.secondary),
          ),
        )

      ],
    ));
  }
}
