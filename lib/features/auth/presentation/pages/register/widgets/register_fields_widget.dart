part of 'register_widgets_imports.dart';

class RegisterFieldsWidget extends StatelessWidget {
  final RegisterController controller;

  const RegisterFieldsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           const  CustomFieldHeaderText(title: "رقم الهوية أو الإقامة"),
            GenericTextField(
              controller: controller.idController,
              contentPadding: const EdgeInsets.all(20).r,
              enableBorderColor: Colors.transparent,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.number,
              action: TextInputAction.next,
              validate: (val) => val!.validateNationalId(),
              inputFormatters: [
                LengthLimitingTextInputFormatter(10),
                FilteringTextInputFormatter.digitsOnly,
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              ],
              prefixIcon: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  Res.iD,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
            ),
            Gaps.vGap32,
           const CustomFieldHeaderText(title: "البريد الإلكتروني"),
            GenericTextField(
              controller: controller.emailController,
              contentPadding: const EdgeInsets.all(20).r,
              enableBorderColor: Colors.transparent,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.emailAddress,
              action: TextInputAction.done,
              validate: (val) => val?.validateEmail(),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  Res.email,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
            ),
            Gaps.vGap32,
            const CustomFieldHeaderText(title: "مصدر الدخل"),
            BlocBuilder<GenericBloc<List<UserTypeModel>>,
                GenericState<List<UserTypeModel>>>(
              bloc: controller.userTypesCubit,
              builder: (context, state) {
                return CustomDropDownWidget<UserTypeModel>().show(
                  dropdownMenuEntries: state.data
                      .map((e) => DropdownMenuEntryItem(
                          value: e,
                          child: Text(
                            e.name,
                            style: AppTextStyle.s16_w500(
                                color: context.colors.textColor),
                          )))
                      .toList(),
                  initialSelection: state.data
                      .firstWhereOrNull((element) => element.isSelected!),
                  onSelected: (value) {
                    controller.selectedUserType = value;
                    for (var element in state.data) {
                      element.isSelected = element == value;
                    }
                    controller.userTypesCubit
                        .onUpdateData(controller.userTypes);
                  },
                  icon: Res.money,
                  validate: (val) => val
                );
              },
            ),
            Gaps.vGap32,
            const CustomFieldHeaderText(title: "هل أنت شخص معرّض سياسياً ؟"),
            // Row(
            //   children: [
            //      const CustomFieldHeaderText(title: "هل أنت شخص معرّض سياسياً ؟"),
            //     Gaps.hGap4,
            //     Image.asset(
            //       Res.toolTip,
            //       height: 20.w,
            //       width: 20.w,
            //     ),
            //   ],
            // ),
            BlocBuilder<GenericBloc<List<UserTypeModel>>,
                GenericState<List<UserTypeModel>>>(
              bloc: controller.politicalCubit,
              builder: (context, state) {
                return CustomDropDownWidget<UserTypeModel>().show(
                  dropdownMenuEntries: state.data
                      .map((e) => DropdownMenuEntryItem(
                          value: e,
                          child: Text(
                            e.name,
                            style: AppTextStyle.s16_w500(
                                color: context.colors.textColor),
                          )))
                      .toList(),
                  initialSelection: state.data
                      .firstWhereOrNull((element) => element.isSelected!),
                  onSelected: (value) {
                    controller.selectedPoliticalType = value;
                    for (var element in state.data) {
                      element.isSelected = element == value;
                    }
                    controller.politicalCubit
                        .onUpdateData(controller.political);
                  },
                  icon: Res.politic,
                    validate: (val) => val

                );
              },
            )
          ],
        ),
      ),
    );
  }
}
