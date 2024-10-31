part of 'profile_widgets_imports.dart';

class ShareAppWidget extends StatelessWidget {
  const ShareAppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.shareAppIcon,
      text: "شارك التطبيق",
      onTap: () {
        if (Platform.isAndroid) {
          Share.share("""
                                  هل تريد طريقة سهلة لإدارة احتياجاتك المالية؟ MONEYMOON هو التطبيق المناسب لك. قم بتنزيله اليوم: https://onelink.to/agez3k""");
        } else {
          Share.share("""
                                  هل تريد طريقة سهلة لإدارة احتياجاتك المالية؟ MONEYMOON  هو التطبيق المناسب لك. قم بتنزيله اليوم:  https://onelink.to/agez3k""");
        }
      },
    );
  }
}
