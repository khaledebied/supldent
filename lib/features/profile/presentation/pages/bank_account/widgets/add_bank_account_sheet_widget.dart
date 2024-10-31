part of 'bank_account_widgets_imports.dart';

class AddBankAccountSheetWidget extends StatelessWidget {
  final BankAccountController controller;

  const AddBankAccountSheetWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Gaps.vGap15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "إضافة حساب بنكي",
                style: AppTextStyle.s16_w700(
                  color: context.colors.textColor,
                ),
              ),
              InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(
                  Icons.close,
                  size: 25,
                  color: context.colors.textColor,
                ),
              ),
            ],
          ),
          Gaps.vGap32,
          Text(
            ":(IBAN) أدخل حسابك البنكي",
            style: AppTextStyle.s12_w500(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.text,
            action: TextInputAction.done,
            validate: (value) => value!.validateEmpty(),
          ),
          Gaps.vGap20,
          Text(
            "البنك المدخل للتأكيد:",
            style: AppTextStyle.s12_w500(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          Container(
            height: 95.h,
            padding: const EdgeInsets.all(12).w,
            decoration: BoxDecoration(
              color: context.colors.white,
              borderRadius: BorderRadius.circular(8).r,
              border: Border.all(
                color: context.colors.greyWhite,
              ),
            ),
            child: Center(
              child: Image.asset(
                Res.ahlyBank,
                scale: 2,
              ),
            ),
          ),
          Gaps.vGap20,
          Row(
            children: [
              BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
                bloc: controller.addAccountBloc,
                builder: (context, state) {
                  return Theme(
                    data: ThemeData(
                      checkboxTheme: CheckboxThemeData(
                        fillColor: MaterialStateProperty.resolveWith<Color>((states) {
                          if (states.contains(MaterialState.selected)) {
                            return Colors.green;
                          }
                          return Colors.white;
                        }),
                        side: const BorderSide(color: Colors.grey, width: 2), // Border when unchecked
                      ),
                    ),
                    child: SizedBox(
                      height: Checkbox.width,
                      width: Checkbox.width,
                      child: Checkbox(
                        value: state.data,
                        onChanged: (v) => controller.addAccountBloc.onUpdateData(!state.data),
                        activeColor: context.colors.primary,
                        checkColor: context.colors.white,
                      ),
                    ),
                  );
                },
              ),
              Gaps.hGap10,
              Text(
                "أقرّ بصحّة الحساب البنكي أعلاه وأنه حسابي الشخصي.",
                style: AppTextStyle.s12_w500(
                  color: context.colors.textColor,
                ),
              ),
            ],
          ),
          Gaps.vGap20,
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: controller.addAccountBloc,
            builder: (context, state) {
              return AppTextButton.maxPrimary(
                text: "أضف",
                enabled: state.data ? true :  false,
              );
            },
          )
        ],
      ),
    );
  }
}
