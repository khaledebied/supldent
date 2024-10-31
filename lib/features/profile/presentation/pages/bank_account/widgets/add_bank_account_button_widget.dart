part of'bank_account_widgets_imports.dart';

class AddBankAccountButtonWidget extends StatelessWidget {
  final BankAccountController controller;

  const AddBankAccountButtonWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16).w,
          child: AppTextButton.maxPrimary(
            text: "أضف حساب",
            onPressed: () =>
                AppBottomSheets.showBasicSheet(
                  context: context,
                  child: AddBankAccountSheetWidget(controller: controller),
                ),
          ),
        ),
      ],
    );
  }
}
