part of 'complete_profile_page_imports.dart';

class CompleteProfilePageController {
  late final CompleteProfileCubit cubit;
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final businessController = TextEditingController();
  final licenseController = TextEditingController();
  final specialtyCubit = GenericBloc<String?>(null);

  void init() {
    cubit = getIt<CompleteProfileCubit>();
  }

  void dispose() {
    cubit.close();
    nameController.dispose();
    phoneController.dispose();
    businessController.dispose();
    licenseController.dispose();
    specialtyCubit.close();
  }

  Future<void> submit({required bool isBuyer}) async {
    if (!formKey.currentState!.validate()) return;
    await cubit.submitProfile(
      fullName: nameController.text.trim(),
      phone: phoneController.text.trim(),
      specialty: isBuyer ? specialtyCubit.state.data : null,
      businessName: !isBuyer ? businessController.text.trim() : null,
      licenseNumber: !isBuyer ? licenseController.text.trim() : null,
    );
  }

  void onSuccess(BuildContext context, bool isBuyer) {
    if (isBuyer) {
      context.router.replaceAll([const BuyerSuccessRoute()]);
    } else {
      context.router.replaceAll([const SellerPendingRoute()]);
    }
  }
}
