part of'profile_widgets_imports.dart';
class CustomCardWidget extends StatelessWidget {
  final String icon;
  final String text;
  final Widget? child;
  final Function() onTap;
  const CustomCardWidget({super.key, required this.icon, required this.text, this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                icon,
                scale: 3,
              ),
              Gaps.hGap8,
              Text(
                text,
                style: AppTextStyle.s13_w500(
                  color: context.colors.profileTextColor,
                ),
              ),
            ],
          ),
          child ?? Image.asset(
            Res.arrowIcon,
            scale: 2.5,
          )
        ],
      ),
    );
  }
}
