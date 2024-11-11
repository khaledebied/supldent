part of'contact_us_widgets_imports.dart';
class ContactUsButtonWidget extends StatelessWidget {
  final ContactUsController controller;
  const ContactUsButtonWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AppTextButton.maxPrimary(
      text: "إرسال",
      enabled: false,
    );
  }
}
