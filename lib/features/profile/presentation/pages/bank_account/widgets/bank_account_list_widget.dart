part of 'bank_account_widgets_imports.dart';

class BankAccountListWidget extends StatelessWidget {
  final BankAccountController controller;
  final BankAccountDomain model;

  const BankAccountListWidget({super.key, required this.controller, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Gaps.vGap20,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16).w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      model.accountImage,
                      scale: 3,
                    ),
                    Gaps.hGap10,
                    Text(
                      model.accountName,
                      style: AppTextStyle.s14_w700(color: context.colors.primary),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => AppBottomSheets.showCustomErrorSheet(
                    const DeleteBankAccountWidget(),
                    context: context,
                    errorTitle: "حذف هذا الحساب البنكي ؟",
                  ),
                  child: SvgPicture.asset(
                    Res.deleteBankIcon,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            thickness: 1,
            height: 30,
            color: context.colors.greyWhite,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16).w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "كود IBAN",
                  style: AppTextStyle.s12_w700(color: context.colors.textGreyColor),
                ),
                Text(
                  model.accountNumber,
                  style: AppTextStyle.s12_w500(color: context.colors.subTextGreyColor),
                ),
              ],
            ),
          ),
          Gaps.vGap20,
        ],
      ),
    );
  }
}
