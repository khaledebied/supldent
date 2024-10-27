part of 'profile_widgets_imports.dart';

class SocialMediaWidget extends StatelessWidget {
  const SocialMediaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          onTap: () async {
            await ShareServices().launchURL(url: 'https://www.linkedin.com/company/moneymoonsa/');
          },
          child: Image.asset(
            Res.linkedIn,
            scale: 2.5,
          ),
        ),
        // const SizedBox(
        //   width: 25,
        // ),
        InkWell(
          onTap: () async {
            await ShareServices().launchURL(url: 'https://wa.me/966556009797');
          },
          child: Image.asset(
            Res.whatsapp,
            scale: 2.5,
          ),
        ),
        // const SizedBox(
        //   width: 25,
        // ),
        InkWell(
          onTap: () async {
            await ShareServices().launchURL(url: 'https://twitter.com/moneymoon_app/');
          },
          child: Image.asset(
            Res.twitter,
            scale: 2.5,
          ),
        ),
        // const SizedBox(
        //   width: 25,
        // ),
        InkWell(
          onTap: () async {
            await ShareServices().launchURL(url: 'http://moneymoon.sa/');
          },
          child: Image.asset(
            Res.website,
            scale: 2.5,
          ),
        ),
      ],
    );
  }
}
