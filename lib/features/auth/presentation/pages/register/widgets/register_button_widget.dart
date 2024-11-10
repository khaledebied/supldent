part of 'register_widgets_imports.dart';

class RegisterButtonWidget extends StatelessWidget {
  final RegisterController controller;

  const RegisterButtonWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => controller.getTermsAndConditions(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "بالضغط على تأكيد فأنت توافق على ",
                style: AppTextStyle.s11_w500(color: context.colors.textColor),
              ),
              InkWell(
                onTap: () => controller.onClickTermsAndConditions(context),
                child: Text(
                  " الشروط والأحكام وسياسة الخصوصية ",
                  style: AppTextStyle.s11_w500(color: context.colors.textColor)
                      .copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: context.colors.textColor,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        Gaps.vGap20,
        BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
          bloc: controller.isDisabledCubit,
          builder: (context, state) {
            return DisableWidget(
              isDisable: false,
              child: LoadingButton(
                title: "تأكيد",
                btnKey: controller.btnKey,
                onTap: () => controller.onConfirmRegister(context),
              ),
            );
          },
        )
      ],
    );
  }
}
