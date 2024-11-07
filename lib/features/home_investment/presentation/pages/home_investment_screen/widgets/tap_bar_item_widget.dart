part of 'home_investment_screen_widgets_imports.dart';

class TapBarItemWidget extends StatelessWidget {
  final int index;
  final int current;
  final String title;

  const TapBarItemWidget({
    super.key,
    required this.index,
    required this.current,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    var textColor =
    current == index ? context.colors.white : context.colors.black;
    var containerColor =
    current == index ? context.colors.primary : context.colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10).w,
      // padding: Dimens.margiH10V5,
      // margin: Dimens.margiH10V5,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: Dimens.borderRadius30PX,
      ),
      child: Text(
        title,
        style: AppTextStyle.s14_w500(color: textColor),
      ),
    );
  }
}
