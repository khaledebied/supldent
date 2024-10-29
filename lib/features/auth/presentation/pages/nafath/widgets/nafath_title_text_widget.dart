part of'nafath_widget_imports.dart';
class NafathTitleTextWidget extends StatelessWidget {
  const NafathTitleTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimationContainer(
      index: 2,
      vertical: false,
      duration: const Duration(milliseconds: 500),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: "توثيق الهوية الوطنية في منصة ",
          style: AppTextStyle.s24_w700(
              color: context.colors.textColor)
              .copyWith(height: 1.5, fontFamily: "IBMPlexArabic"),
          children: <TextSpan>[
            TextSpan(
                text: "نفاذ",
                style: AppTextStyle.s24_w700(
                    color: context.colors.tealColor)
                    .copyWith(
                    height: 2, fontFamily: "IBMPlexArabic")),
          ],
        ),
      ),
    );
  }
}
