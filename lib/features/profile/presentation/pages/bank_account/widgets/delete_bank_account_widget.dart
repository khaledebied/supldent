part of'bank_account_widgets_imports.dart';
class DeleteBankAccountWidget extends StatelessWidget {
  const DeleteBankAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
    );
  }
}
