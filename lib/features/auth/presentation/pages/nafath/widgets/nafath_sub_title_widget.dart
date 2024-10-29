part of'nafath_widget_imports.dart';
class NafathSubTitleWidget extends StatelessWidget {
  const NafathSubTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimationContainer(
      index: 3,
      vertical: false,
      duration: const Duration(milliseconds: 700),
      child: Text(
        "لتوثيق هويتك الوطنية وإكمال التسجيل في MONEYMOON، اختر الرقم التالي في منصة نفاذ",
        style: AppTextStyle.s14_w500(
            color: context.colors.subTextGreyColor)
            .copyWith(height: 1.5),
        textAlign: TextAlign.center,
      ),
    );
  }
}
