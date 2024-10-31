part of 'profile_details_widgets_imports.dart';

class ChangePassWidget extends StatelessWidget {
  final ProfileDetailsController controller;
  const ChangePassWidget({super.key, required this.controller});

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
              InkWell(
                onTap: () => AppBottomSheets.showBasicSheet(
                  context: context,
                  child: ChangePassSheetWidget(controller: controller),
                ),
                child: Image.asset(
                  Res.editIcon,
                  width: 16,
                  height: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
