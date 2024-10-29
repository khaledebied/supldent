part of 'onboarding_widgets_imports.dart';

class SecondPageItemWidget extends StatelessWidget {
  final String image;
  final String title;
final int index;
  const SecondPageItemWidget(
      {super.key, required this.image, required this.title, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: AnimationContainer(
        index: 1,
        duration:  Duration(milliseconds: index ==0?400:index ==1?600:800),
        child: Row(
          children: [
            Container(
                width: 55.r,
                height: 55.r,
                padding: EdgeInsets.all(5.r),
                margin: EdgeInsetsDirectional.only(end: 10.w),
                decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(10.r)),
                child: SvgPicture.asset(image, width: 45.w, height: 35.h)),
            Gaps.hGap8,
            Expanded(
              child: Text(title,
                  style: AppTextStyle.s16_w700(color: context.colors.primary).copyWith(
                    height: 1.5,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
