part of 'profile_widgets_imports.dart';

class ContactUsWidget extends StatelessWidget {
  const ContactUsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.contactUsIcon,
      text: "تواصل معنا",
      onTap: () => AutoRouter.of(context).push(const ContactUsRoute()),
    );
  }
}
