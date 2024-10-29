part of 'enter_phone_widgets_imports.dart';

class EnterPhoneHeaderWidget extends StatelessWidget {
  const EnterPhoneHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(Translate.of(context).startJourneyWith,
            style: AppTextStyle.s26_w700(color: context.colors.primary),
            textAlign: TextAlign.center),
        Gaps.vGap20,
        SvgPicture.asset(Res.logoBlue, height: 49.w, width: 105.w),
      ],
    );
  }
}
