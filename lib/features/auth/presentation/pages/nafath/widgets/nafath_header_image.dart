part of'nafath_widget_imports.dart';
class NafathHeaderImage extends StatelessWidget {
  const NafathHeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimationContainer(
      index: 1,
      vertical: false,
      scale: true,
      duration: const Duration(milliseconds: 300),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: 50),
        child: Image.asset(
          Res.nafathMobile,
          height: 150,
          width: 150,
        ),
      ),
    );
  }
}
