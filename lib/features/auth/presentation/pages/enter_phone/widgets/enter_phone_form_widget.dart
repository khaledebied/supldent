
part of'enter_phone_widgets_imports.dart';
class EnterPhoneFormWidget extends StatelessWidget {
  final EnterPhoneController controller;
  const EnterPhoneFormWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: GenericTextField(
          controller: controller.phoneController,
          contentPadding: const EdgeInsets.all(20).r,
          enableBorderColor: Colors.transparent,
          fieldTypes: FieldTypes.normal,
          type: TextInputType.phone,
          action: TextInputAction.done,
          textDirection: TextDirection.ltr,
          validate: (val) => val?.validatePhone(),
          maxLength: 9,
          inputFormatters: [
            LengthLimitingTextInputFormatter(9),
            FilteringTextInputFormatter.digitsOnly,
            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
          ],
          suffixIcon: Padding(
            padding: const EdgeInsetsDirectional.only(
                end: 10, top: 17, start: 8),
            child: Text(
              "966+",
              style: AppTextStyle.s14_w800(
                  color: context.colors.textColor),
            ),
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(
              Res.phone,
              height: 20.w,
              width: 20.w,
            ),
          ),
        ),
      ),
    );
  }
}
