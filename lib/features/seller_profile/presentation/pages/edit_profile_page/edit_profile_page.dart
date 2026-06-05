part of 'edit_profile_page_imports.dart';

@RoutePage()
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final EditProfilePageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = EditProfilePageController()..init(context);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(title: 'تعديل الملف الشخصي'),
      body: Form(
        key: _controller.formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          children: [
            Center(
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Container(
                    width: 88.r,
                    height: 88.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.sellerOrange.withValues(alpha: 0.15),
                      border: Border.all(
                        color: colors.sellerOrange.withValues(alpha: 0.4),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.person_outline_rounded,
                      size: 40.r,
                      color: colors.sellerOrange,
                    ),
                  ),
                  Container(
                    width: 28.r,
                    height: 28.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.sellerOrange,
                      boxShadow: [
                        BoxShadow(
                          color: colors.black.withValues(alpha: 0.15),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.camera_alt_outlined,
                      size: 14.r,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 28.h),
            CustomFieldHeaderText(title: 'الاسم الكامل'),
            GenericTextField(
              controller: _controller.nameController,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.name,
              hint: 'أدخل اسمك الكامل',
              action: TextInputAction.next,
              validate: (v) => (v == null || v.isEmpty) ? 'الاسم مطلوب' : null,
            ),
            SizedBox(height: 16.h),
            CustomFieldHeaderText(title: 'اسم المتجر'),
            GenericTextField(
              controller: _controller.storeNameController,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.text,
              hint: 'أدخل اسم متجرك',
              action: TextInputAction.next,
              validate: (v) => null,
            ),
            SizedBox(height: 16.h),
            CustomFieldHeaderText(title: 'البريد الإلكتروني'),
            GenericTextField(
              controller: _controller.emailController,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.emailAddress,
              hint: 'example@email.com',
              action: TextInputAction.next,
              validate: (v) =>
                  (v == null || !v.contains('@')) ? 'البريد غير صحيح' : null,
            ),
            SizedBox(height: 16.h),
            CustomFieldHeaderText(title: 'رقم الجوال'),
            GenericTextField(
              controller: _controller.phoneController,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.phone,
              hint: '05XXXXXXXX',
              action: TextInputAction.next,
              validate: (v) => null,
            ),
            SizedBox(height: 16.h),
            CustomFieldHeaderText(title: 'المدينة'),
            GenericTextField(
              controller: _controller.cityController,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.text,
              hint: 'مثال: الرياض',
              action: TextInputAction.done,
              validate: (v) => null,
            ),
            SizedBox(height: 32.h),
            AsyncButton(
              text: 'حفظ التغييرات',
              bgColor: colors.sellerOrange,
              txtColor: Colors.white,
              onPressed: () => _controller.onSave(context),
            ),
          ],
        ),
      ),
    );
  }
}
