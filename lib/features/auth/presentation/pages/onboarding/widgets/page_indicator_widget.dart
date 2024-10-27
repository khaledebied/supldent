part of'onboarding_widgets_imports.dart';
class PageIndicatorWidget extends StatelessWidget {
  const PageIndicatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Container(
          width: 30,
          height: 7,
          decoration:  BoxDecoration(
            color: context.colors.primary,
            borderRadius: const BorderRadius.all(Radius.circular(20)),
          ),
        ),
        Gaps.hGap8,
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.5),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}
