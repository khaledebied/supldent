part of'profile_widgets_imports.dart';
class FaqWidget extends StatelessWidget {
  const FaqWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.faqIcon,
      text: "الاسئله الشائعه",
      onTap: () => AutoRouter.of(context).push(const FaqRoute()),
    );
  }
}
