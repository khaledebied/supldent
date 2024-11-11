part of'contact_us_widgets_imports.dart';
class ContactUsBackgroundWidget extends StatelessWidget {
  const ContactUsBackgroundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      child: Image.asset(
        Res.otpFooter,
        scale: 2.7,
      ),
    );
  }
}
