part of 'profile_details_widgets_imports.dart';

class ChangeEmailWidget extends StatelessWidget {
  const ChangeEmailWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomEmptyCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "البريد الإلكتروني",
                style: AppTextStyle.s12_w500(color: context.colors.textGreyColor),
              ),
              InkWell(
                onTap: () => AppBottomSheets.showBasicSheet(
                  child: const ChangeEmailSheetWidget(),
                  context: context,
                ),
                child: Image.asset(
                  Res.editIcon,
                  width: 16,
                  height: 16,
                ),
              ),
            ],
          ),
          Gaps.vGap20,
          Row(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Res.emailBoldIcon,
                    scale: 3,
                  ),
                  Gaps.hGap15,
                  Text(
                    "ahmed@gmail.com",
                    style: AppTextStyle.s12_w500(color: context.colors.subTextGreyColor),
                  ),
                ],
              ),
              Gaps.empty,
            ],
          ),
        ],
      ),
    );
  }
}
