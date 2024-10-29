
part of'otp_widgets_imports.dart';
class OtpHeaderWidget extends StatelessWidget {
  final String phone;
  const OtpHeaderWidget({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return Column(
      children: [
        SvgPicture.asset(Res.lock,width: 44.r,height: 44.r,),
        Gaps.vGap32,
        Text(Translate.of(context).enterOtp,
            style: AppTextStyle.s26_w700(color: context.colors.primary),
            textAlign: TextAlign.center),
        Gaps.vGap32,
        Directionality(
          textDirection: lang=="en"?TextDirection.ltr:TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(Translate.of(context).otpDesc,
                  style: AppTextStyle.s14_w500(color: context.colors.textColor),
                  textAlign: TextAlign.center),
              FittedBox(
                child: Text(" 966$phone+",
                    style: AppTextStyle.s14_w500(color: context.colors.textColor),
                    textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
