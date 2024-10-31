part of 'profile_details_widgets_imports.dart';

class DeleteAccountWidget extends StatelessWidget {
  const DeleteAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => AppBottomSheets.showCustomErrorSheet(
        Padding(
          padding: const EdgeInsets.only(bottom: 15).w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "نعم",
                style: AppTextStyle.s17_w700(
                  color: context.colors.dangerColor,
                ),
              ),
              Container(
                height: 40,
                width: 1,
                color: context.colors.greyWhite,
              ),
              InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Text(
                  "إلغاء",
                  style: AppTextStyle.s17_w500(
                    color: context.colors.subTextGreyColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        context: context,
        errorTitle: "تأكيد حذف الحساب",
      ),
      child: Center(
        child: Text(
          "حذف الحساب",
          style: AppTextStyle.s14_w500(color: context.colors.dangerColor),
        ),
      ),
    );
  }
}
