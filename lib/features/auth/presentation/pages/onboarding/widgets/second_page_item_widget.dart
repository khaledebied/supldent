part of 'onboarding_widgets_imports.dart';

class SecondPageItemWidget extends StatelessWidget {
  final String image;
  final String title;

  const SecondPageItemWidget(
      {super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return AnimationContainer(
      index: 1,
      duration: const Duration(milliseconds: 400),
      child: Row(
        children: [
          Container(
              width: 58.w,
              height: 58.h,
              decoration: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: BorderRadius.circular(10.r)),
              child: SvgPicture.asset(image, width: 45.w, height: 35.h)),
          Gaps.hGap8,
          Expanded(
            child: Text(title,
                style: AppTextStyle.s18_w700(color: context.colors.primary).copyWith(
                  height: 1.5,
                )),
          ),
        ],
      ),
    );
  }
}
