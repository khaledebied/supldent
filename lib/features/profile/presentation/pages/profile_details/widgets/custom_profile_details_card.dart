part of 'profile_details_widgets_imports.dart';

class CustomProfileDetailsCard extends StatelessWidget {
  final String title;
  final String subTitle;
  const CustomProfileDetailsCard({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyle.s12_w700(color: context.colors.textGreyColor),
        ),
        Text(
          subTitle,
          style: AppTextStyle.s14_w500(color: context.colors.subTextGreyColor),
        ),
      ],
    );
  }
}
