part of'forget_id_page_imports.dart';
class ForgetIdPage extends StatefulWidget {
  final ForgetPasswordController pageController;
  const ForgetIdPage({super.key, required this.pageController});

  @override
  State<ForgetIdPage> createState() => _ForgetIdPageState();
}

class _ForgetIdPageState extends State<ForgetIdPage> {
  ForgetIdPageController controller = ForgetIdPageController();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: ListView(
        padding: const EdgeInsetsDirectional.only(
            start: 25, end: 25, bottom: 10),
        children: [
          const  CustomFieldHeaderText(title: "رقم الهوية أو الإقامة"),
          GenericTextField(
            controller: controller.idController,
            contentPadding: const EdgeInsets.all(20).r,
            enableBorderColor: Colors.transparent,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.number,
            action: TextInputAction.next,

            validate: (val) => val?.validateNationalId(),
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
          Gaps.vGap20,
          const  CustomFieldHeaderText(title: "تنتهي يوم"),
          GenericTextField(
            controller: controller.expireController,
            contentPadding: const EdgeInsets.all(20).r,
            enableBorderColor: Colors.transparent,
            fieldTypes: FieldTypes.clickable,
            type: TextInputType.datetime,
            action: TextInputAction.done,
            onTab: ()=>controller.showDatePicker(context),
            validate: (val) => val?.validateEmpty(),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10.0),
              child: SvgPicture.asset(
                Res.iD,
                height: 20.w,
                width: 20.w,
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
      ),
    );
  }
}
