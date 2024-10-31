part of 'profile_details_widgets_imports.dart';

class ChangePassSheetWidget extends StatelessWidget {
  final ProfileDetailsController controller;

  const ChangePassSheetWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: MediaQuery
          .of(context)
          .viewInsets
          .bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Gaps.vGap15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "تغيير الرمز السري",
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
            "الرمز السري القديم",
            style: AppTextStyle.s12_w500(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: controller.oldPassBloc,
            builder: (context, state) {
              return GenericTextField(
                controller: controller.oldPassword,
                fieldTypes: state.data ? FieldTypes.normal : FieldTypes.password,
                type: TextInputType.text,
                action: TextInputAction.next,
                validate: (value) => value!.validatePassword(),
                suffixIcon: InkWell(
                  onTap: () => controller.oldPassBloc.onUpdateData(!state.data),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Icon(
                      state.data ? Icons.visibility : Icons.visibility_off,
                      color: context.colors.subTextGreyColor,
                    ),
                  ),
                ),
              );
            },
          ),
          Gaps.vGap32,
          Text(
            "الرمز السري الجديد",
            style: AppTextStyle.s12_w500(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: controller.newPassBloc,
            builder: (context, state) {
              return GenericTextField(
                controller: controller.newPassword,
                fieldTypes: state.data ? FieldTypes.normal : FieldTypes.password,
                type: TextInputType.text,
                action: TextInputAction.next,
                validate: (value) => value!.validatePassword(),
                suffixIcon: InkWell(
                  onTap: () => controller.newPassBloc.onUpdateData(!state.data),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Icon(
                      state.data ? Icons.visibility : Icons.visibility_off,
                      color: context.colors.subTextGreyColor,
                    ),
                  ),
                ),
              );
            },
          ),
          Gaps.vGap32,
          Text(
            "تأكيد الرمز السري الجديد",
            style: AppTextStyle.s12_w500(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: controller.confirmNewPassBloc,
            builder: (context, state) {
              return GenericTextField(
                controller: controller.confirmNewPassword,
                fieldTypes: state.data ? FieldTypes.normal : FieldTypes.password,
                type: TextInputType.text,
                action: TextInputAction.next,
                validate: (value) => value?.validatePasswordConfirm(pass: controller.newPassword.text),
                suffixIcon: InkWell(
                  onTap: () => controller.confirmNewPassBloc.onUpdateData(!state.data),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Icon(
                      state.data ? Icons.visibility : Icons.visibility_off,
                      color: context.colors.subTextGreyColor,
                    ),
                  ),
                ),
              );
            },
          ),
          Gaps.vGap20,
          AppTextButton.maxPrimary(
            text: "تغيير",
            enabled: false,
          )
        ],
      ),
    );
  }
}
