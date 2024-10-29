part of'nafath_widget_imports.dart';
class NafathNumberWidget extends StatelessWidget {
  const NafathNumberWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimationContainer(
      index: 4,
      vertical: false,
      scale: true,
      duration: const Duration(milliseconds: 800),
      child: Text("75",
          textAlign: TextAlign.center,
          style: AppTextStyle.s45_w700(
              color: context.colors.secondary)),
    );
  }
}
