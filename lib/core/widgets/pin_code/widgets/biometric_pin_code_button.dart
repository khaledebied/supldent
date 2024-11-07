part of
'custom_pin_code_widgets_imports.dart';
class BiometricPinCodeButton extends StatelessWidget {
  final Function ()onClickBioMetric;
  const BiometricPinCodeButton({super.key, required this.onClickBioMetric});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onClickBioMetric,
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color:context.colors.white, width: .5),
        ),
        child: SvgPicture.asset(Res.faceid),
      ),
    );
  }
}
