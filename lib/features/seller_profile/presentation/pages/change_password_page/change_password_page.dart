part of 'change_password_page_imports.dart';

@RoutePage()
class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  late final ChangePasswordPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ChangePasswordPageController();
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
      appBar: DefaultAppBar(title: 'تغيير كلمة المرور'),
      body: Form(
        key: _controller.formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          children: [
            Center(
              child: Container(
                width: 72.r,
                height: 72.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.sellerOrange.withValues(alpha: 0.1),
                ),
                child: Icon(
                  Icons.lock_outline_rounded,
                  size: 34.r,
                  color: colors.sellerOrange,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            CustomFieldHeaderText(title: 'كلمة المرور الحالية'),
            GenericTextField(
              controller: _controller.currentPasswordController,
              fieldTypes: FieldTypes.password,
              type: TextInputType.visiblePassword,
              hint: 'أدخل كلمة المرور الحالية',
              action: TextInputAction.next,
              validate: (v) =>
                  (v == null || v.isEmpty) ? 'هذا الحقل مطلوب' : null,
            ),
            SizedBox(height: 16.h),
            CustomFieldHeaderText(title: 'كلمة المرور الجديدة'),
            GenericTextField(
              controller: _controller.newPasswordController,
              fieldTypes: FieldTypes.password,
              type: TextInputType.visiblePassword,
              hint: 'أدخل كلمة المرور الجديدة',
              action: TextInputAction.next,
              validate: (v) =>
                  (v == null || v.length < 8) ? 'يجب أن تكون 8 أحرف على الأقل' : null,
            ),
            SizedBox(height: 16.h),
            CustomFieldHeaderText(title: 'تأكيد كلمة المرور'),
            GenericTextField(
              controller: _controller.confirmPasswordController,
              fieldTypes: FieldTypes.password,
              type: TextInputType.visiblePassword,
              hint: 'أعد إدخال كلمة المرور الجديدة',
              action: TextInputAction.done,
              validate: (v) =>
                  v != _controller.newPasswordController.text
                      ? 'كلمتا المرور غير متطابقتين'
                      : null,
            ),
            SizedBox(height: 32.h),
            AsyncButton(
              text: 'تغيير كلمة المرور',
              bgColor: colors.sellerOrange,
              txtColor: Colors.white,
              onPressed: () => _controller.onChangePassword(context),
            ),
          ],
        ),
      ),
    );
  }
}
