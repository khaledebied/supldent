part of'profile_details_widgets_imports.dart';
class ChangePassWidget extends StatelessWidget {
  const ChangePassWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomEmptyCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "تغيير الرمز السري",
                style: AppTextStyle.s12_w500(color: context.colors.textGreyColor),
              ),
              Image.asset(
                Res.editIcon,
                width: 16,
                height: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
