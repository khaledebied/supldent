part of 'contact_us_widgets_imports.dart';

class ContactUsFormWidget extends StatelessWidget {
  final ContactUsController controller;

  const ContactUsFormWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "الاسم",
            style: AppTextStyle.s12_w700(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          GenericTextField(
            controller: controller.nameController,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.name,
            action: TextInputAction.next,
            validate: (value) => value!.validateName(),
            prefixIcon: Image.asset(Res.nationalIdIcon, scale: 2.5),
          ),
          Gaps.vGap20,
          Text(
            "البريد الإلكتروني",
            style: AppTextStyle.s12_w700(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          GenericTextField(
            controller: controller.emailController,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.emailAddress,
            action: TextInputAction.next,
            validate: (value) => value!.validateEmail(),
            prefixIcon: Image.asset(Res.emailBoldIcon, scale: 2.5),
          ),
          Gaps.vGap20,
          Text(
            "رقم الجوال",
            style: AppTextStyle.s12_w700(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          Directionality(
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
                    end: 10, top: 18, start: 8),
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
          Gaps.vGap20,
          Text(
            "نوع الطلب",
            style: AppTextStyle.s12_w700(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          GenericTextField(
            controller: controller.orderTypeController,
            fieldTypes: FieldTypes.clickable,
            type: TextInputType.text,
            action: TextInputAction.next,
            validate: (value) => value!.validateEmpty(),
            prefixIcon: Image.asset(Res.billIcon, scale: 2.5),
          ),
          Gaps.vGap20,
          Text(
            "المرفقات",
            style: AppTextStyle.s12_w700(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          BlocBuilder<GenericBloc<File?>, GenericState<File?>>(
            bloc: controller.imageCubit,
            builder: (context, state) {
              return GenericTextField(
                controller: controller.orderTypeController,
                fieldTypes: FieldTypes.clickable,
                type: TextInputType.text,
                action: TextInputAction.next,
                validate: (value) => value!.noValidate(),
                onTab: () => controller.getImage(context),
                prefixIcon: Image.asset(Res.dataIcon, height: 15, width: 15),
                hint: state.data == null ? "رفع ملف" : "تم رفع الملف",
              );
            },
          ),
          BlocBuilder<GenericBloc<File?>, GenericState<File?>>(
            bloc: controller.imageCubit,
            builder: (_, state) {
              if (state.data == null) {
                return Container();
              } else {
                return Container(
                  height: 100,
                  width: 100,
                  margin: const EdgeInsets.symmetric(
                      vertical: 10, horizontal: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      image: FileImage(state.data!),
                    ),
                  ),
                  alignment: Alignment.topLeft,
                  child: Container(
                    margin: const EdgeInsets.all(6),
                    child: InkWell(
                      onTap: () =>
                          controller.removeImage(),
                      child: Icon(Icons.close, color: Colors.red,),
                    ),
                  ),
                );
              }
            },
          ),
          Gaps.vGap20,
          Text(
            "تفاصيل الطلب",
            style: AppTextStyle.s12_w700(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          GenericTextField(
            controller: controller.descController,
            fieldTypes: FieldTypes.rich,
            type: TextInputType.text,
            action: TextInputAction.done,
            validate: (value) => value!.validateEmpty(),
            max: 5,
            maxLength: 500,
            prefixIcon: Image.asset(Res.editIcon, scale: 2.5),
          ),
        ],
      ),
    );
  }
}
