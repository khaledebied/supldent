part of 'login_page_widgets_imports.dart';

class OrDividerWidget extends StatelessWidget {
  const OrDividerWidget({
    super.key,
    required this.label,
    required this.colors,
  });

  final String label;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: colors.disableGray, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            label,
            style: AppTextStyle.s14_w400(color: colors.subTextGreyColor),
          ),
        ),
        Expanded(child: Divider(color: colors.disableGray, thickness: 1)),
      ],
    );
  }
}
