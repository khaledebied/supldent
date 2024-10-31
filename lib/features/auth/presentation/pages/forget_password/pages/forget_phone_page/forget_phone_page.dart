part of'forget_phone_page_imports.dart';


class ForgetPhonePage extends StatefulWidget {
  final ForgetPasswordController pageController;
  const ForgetPhonePage({super.key, required this.pageController});

  @override
  State<ForgetPhonePage> createState() => _ForgetPhonePageState();
}

class _ForgetPhonePageState extends State<ForgetPhonePage> {
  ForgetPhonePageController controller = ForgetPhonePageController();
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsetsDirectional.only(
          start: 25, end: 25, bottom: 10),
      children: [
        const CustomFieldHeaderText(title: "أدخل رقم الجوال المستخدم في التسجيل"),
        Form(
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
        ),
        Gaps.vGap20,
        LoadingButton(
          margin:  EdgeInsets.zero,
            title: "إرسال",
            btnKey: controller.btnKey,
            onTap: () {
            if(controller.formKey.currentState!.validate()) {
              controller.btnKey.currentState!.animateForward();
              Future.delayed(const Duration(seconds: 1), () {
                controller.btnKey.currentState!.animateReverse();
                widget.pageController.nextPage();
              });
            }}),
      ],
    );
  }
}