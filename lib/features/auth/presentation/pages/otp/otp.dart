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
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
          backgroundColor: context.colors.background,
          body: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  child: Image.asset(Res.loginBGHeader, scale: 2),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Image.asset(Res.loginBGFooter, scale: 2),
                ),
              ],
            ),
          )),
    );
    ;
  }
}
