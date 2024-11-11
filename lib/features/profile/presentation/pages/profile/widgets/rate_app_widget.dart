part of'profile_widgets_imports.dart';
class RateAppWidget extends StatelessWidget {
  const RateAppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.rateAppIcon,
      text: "قيم التطبيق",
      onTap: () async{
        final inAppReview = InAppReview.instance;
        await inAppReview.openStoreListing(
            appStoreId: "6451109474");
      },
    );
  }
}
