part of 'edit_profile_page_imports.dart';

class EditProfilePageController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final storeNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();

  void init(BuildContext context) {
    final user = context.read<UserCubit>().state.model;
    if (user != null) {
      nameController.text = '${user.firstName} ${user.lastName}'.trim();
      emailController.text = user.email;
      phoneController.text = user.phone;
    }
  }

  Future<void> onSave(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    await Future.delayed(const Duration(milliseconds: 600));
    if (!context.mounted) return;
    context.router.maybePop();
  }

  void dispose() {
    nameController.dispose();
    storeNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
  }
}
