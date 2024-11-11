part of 'register_widgets_imports.dart';

class RegisterButtonWidget extends StatelessWidget {
  final RegisterController controller;

  const RegisterButtonWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FittedBox(
          child: InkWell(
            onTap: () => controller.getTermsAndConditions(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  Translate.s.byClickYouAccept,
                  style: AppTextStyle.s11_w500(color: context.colors.textColor),
                ),
                InkWell(
                  onTap: () => controller.onClickTermsAndConditions(context),
                  child: Text(
                   Translate.s.termsAndConditions,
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
        ),
        Gaps.vGap20,
        BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
          bloc: controller.isDisabledCubit,
          builder: (context, state) {
            return DisableWidget(
              isDisable: false,
              child: LoadingButton(
                title: Translate.s.app_confirm,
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
