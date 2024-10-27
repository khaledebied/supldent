
part of'otp_widgets_imports.dart';
class OtpHeaderWidget extends StatelessWidget {
  final String phone;
  const OtpHeaderWidget({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(Res.lock,width: 44.r,height: 44.r,),
        Gaps.vGap32,
        Text("أدخل رمز التحقق",
            style: AppTextStyle.s26_w700(color: context.colors.primary),
            textAlign: TextAlign.center),
        Gaps.vGap32,
        Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("المرسل على الرقم :",
                  style: AppTextStyle.s14_w500(color: context.colors.textColor),
                  textAlign: TextAlign.center),
              Text(" 966$phone+",
                  style: AppTextStyle.s14_w500(color: context.colors.textColor),
                  textAlign: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}
