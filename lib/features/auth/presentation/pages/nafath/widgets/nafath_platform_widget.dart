part of'nafath_widget_imports.dart';
class NafathPlatformWidget extends StatelessWidget {
  const NafathPlatformWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.watch<DeviceCubit>().state.model.locale.languageCode;
    return AnimationContainer(
      index: 5,
      vertical: true,
      duration: const Duration(milliseconds: 1000),
      child: Container(
        height: 60.h,
        margin:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 20).r,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: context.colors.white,
            boxShadow: [
              BoxShadow(
                  color: context.colors.greyWhite,
                  offset: const Offset(2, 2),
                  spreadRadius: 2,
                  blurRadius: 4)
            ],
            borderRadius: BorderRadius.circular(16.r)),
        child: Row(
          children: [
            Image.asset(
              Res.nafathLogo,
              height: 32.r,
              width: 32.r,
            ),
            Gaps.hGap10,
            Text("التوجه إلى منصة نفاذ",
                style: AppTextStyle.s16_w700(
                    color: context.colors.textColor)),
            const Spacer(),
            RotatedBox(
                quarterTurns: lang == 'ar' ? 90 : -90,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: context.colors.primary,
                )),
          ],
        ),
      ),
    );
  }
}
