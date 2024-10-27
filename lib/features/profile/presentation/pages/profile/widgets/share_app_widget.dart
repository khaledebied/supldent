part of'profile_widgets_imports.dart';
class ShareAppWidget extends StatelessWidget {
  const ShareAppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.shareAppIcon,
      text: "شارك التطبيق",
      onTap: () {},
    );
  }
}
