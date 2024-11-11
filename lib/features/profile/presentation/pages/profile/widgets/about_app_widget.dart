part of'profile_widgets_imports.dart';
class AboutAppWidget extends StatelessWidget {
  const AboutAppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.moreInfoIcon,
      text: "عن MONEYMOON",
      onTap: () async{
        await ShareServices().launchURL(url: 'http://moneymoon.sa/');
      },
    );
  }
}
