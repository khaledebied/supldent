part of 'custom_pin_code_widgets_imports.dart';

class CustomPinCodeHeader extends StatelessWidget {
  final bool isConfirming;
  final bool fromLogin;
  final String confirmPin;
  final String enteredPin;

  const CustomPinCodeHeader(
      {super.key,
      required this.isConfirming,
      required this.fromLogin,
      required this.confirmPin,
      required this.enteredPin});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: CustomBackButtonWidget(
              color: Colors.white,
              onTap: () {
                Navigator.of(context).pop();
              }),
        ),
        Gaps.vGap20,
        SvgPicture.asset(Res.whiteLogo, height: 46.h),
        Gaps.vGap32,
        !fromLogin
            ? Text(
                isConfirming ? 'تأكيد الرمز السري' : 'إنشاء الرمز السري',
                style: const AppTextStyle.s20_w700(color: Colors.white),
              )
            : const Text(
                "أدخل الرمز السري",
                style: const AppTextStyle.s20_w700(color: Colors.white),
              ),
        Gaps.vGap32,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(6, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8).r,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: !fromLogin
                      ? (index <
                              (isConfirming
                                  ? confirmPin.length
                                  : enteredPin.length)
                          ? context.colors.secondary
                          : Colors.grey[400])
                      : index < enteredPin.length
                          ? context.colors.secondary
                          : Colors.grey[400],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
