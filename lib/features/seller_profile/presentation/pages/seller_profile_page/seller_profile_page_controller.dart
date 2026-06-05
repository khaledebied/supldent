part of 'seller_profile_page_imports.dart';

class SellerProfilePageController {
  void onEditProfile(BuildContext context) {
    context.router.push(const EditProfileRoute());
  }

  void onChangePassword(BuildContext context) {
    context.router.push(const ChangePasswordRoute());
  }

  void onNotificationsSettings(BuildContext context) {
    context.router.push(const NotificationsSettingsRoute());
  }

  void onAppSettings(BuildContext context) {
    context.router.push(const AppSettingsRoute());
  }

  void onAboutApp(BuildContext context) {
    context.router.push(const AboutAppRoute());
  }

  void onPayouts(BuildContext context) {
    context.router.push(const SellerPayoutsRoute());
  }

  void onInventory(BuildContext context) {
    context.router.push(const SellerInventoryRoute());
  }

  Future<void> onLogout(BuildContext context) async {
    final confirmed = await _showLogoutDialog(context);
    if (!confirmed || !context.mounted) return;
    context.read<DeviceCubit>().updateUserAuth(false);
    context.router.replaceAll([const OnboardingRoute()]);
  }

  Future<bool> _showLogoutDialog(BuildContext context) async {
    final colors = AppColors.of(context);
    return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: colors.white,
            surfaceTintColor: Colors.transparent,
            titleTextStyle: AppTextStyle.s18_w700(color: colors.textColor),
            contentTextStyle:
                AppTextStyle.s14_w400(color: colors.subTextGreyColor),
            title: const Text('تسجيل الخروج'),
            content: const Text('هل أنت متأكد من تسجيل الخروج من الحساب؟'),
            actions: [
              AppTextButton.minCustom(
                text: 'إلغاء',
                bgColor: Colors.transparent,
                txtColor: colors.subTextGreyColor,
                onPressed: () => Navigator.of(ctx).pop(false),
              ),
              AppTextButton.minCustom(
                text: 'خروج',
                bgColor: Colors.transparent,
                txtColor: colors.dangerColor,
                onPressed: () => Navigator.of(ctx).pop(true),
              ),
            ],
          ),
        ) ??
        false;
  }
}
