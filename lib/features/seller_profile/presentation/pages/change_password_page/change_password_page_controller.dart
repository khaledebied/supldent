part of 'change_password_page_imports.dart';

class ChangePasswordPageController {
  final formKey = GlobalKey<FormState>();
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  Future<void> onChangePassword(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    await Future.delayed(const Duration(milliseconds: 600));
    if (!context.mounted) return;
    context.router.maybePop();
  }

  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
  }
}
