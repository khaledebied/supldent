part of 'seller_profile_page_imports.dart';

@RoutePage()
class SellerProfilePage extends StatefulWidget {
  const SellerProfilePage({super.key});

  @override
  State<SellerProfilePage> createState() => _SellerProfilePageState();
}

class _SellerProfilePageState extends State<SellerProfilePage> {
  final _controller = SellerProfilePageController();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, userState) {
          final user = userState.model;
          final fullName = user != null
              ? '${user.firstName} ${user.lastName}'.trim()
              : 'البائع';
          final storeName = user?.email ?? 'متجرك';

          return Column(
            children: [
              ProfileHeaderWidget(
                name: fullName,
                storeName: storeName,
                onEditTap: () => _controller.onEditProfile(context),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: 32.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ProfileStatsWidget(
                        ordersCount: 0,
                        productsCount: 0,
                        memberSince: '2024',
                      ),
                      ProfileMenuSectionWidget(
                        title: 'الحساب',
                        items: [
                          ProfileMenuItemWidget(
                            icon: Icons.person_outline_rounded,
                            title: 'تعديل الملف الشخصي',
                            subtitle: 'الاسم، البريد الإلكتروني، رقم الجوال',
                            onTap: () => _controller.onEditProfile(context),
                          ),
                          ProfileMenuItemWidget(
                            icon: Icons.lock_outline_rounded,
                            title: 'تغيير كلمة المرور',
                            subtitle: 'تأمين حسابك',
                            onTap: () => _controller.onChangePassword(context),
                          ),
                        ],
                      ),
                      ProfileMenuSectionWidget(
                        title: 'المالية',
                        items: [
                          ProfileMenuItemWidget(
                            icon: Icons.account_balance_wallet_outlined,
                            title: 'المدفوعات والسحب',
                            subtitle: 'إدارة رصيدك وطلبات السحب',
                            iconColor: colors.tealColor,
                            iconBgColor: colors.tealColor,
                            onTap: () => _controller.onPayouts(context),
                          ),
                          ProfileMenuItemWidget(
                            icon: Icons.inventory_2_outlined,
                            title: 'المخزون',
                            subtitle: 'إدارة كميات منتجاتك',
                            iconColor: colors.sellerOrange,
                            iconBgColor: colors.sellerOrange,
                            onTap: () => _controller.onInventory(context),
                          ),
                        ],
                      ),
                      ProfileMenuSectionWidget(
                        title: 'الإعدادات',
                        items: [
                          ProfileMenuItemWidget(
                            icon: Icons.settings_outlined,
                            title: 'إعدادات التطبيق',
                            subtitle: 'اللغة والمظهر',
                            onTap: () => _controller.onAppSettings(context),
                          ),
                          ProfileMenuItemWidget(
                            icon: Icons.notifications_outlined,
                            title: 'الإشعارات',
                            subtitle: 'إدارة تنبيهاتك',
                            onTap: () =>
                                _controller.onNotificationsSettings(context),
                          ),
                        ],
                      ),
                      ProfileMenuSectionWidget(
                        title: 'الدعم والمساعدة',
                        items: [
                          ProfileMenuItemWidget(
                            icon: Icons.headset_mic_outlined,
                            title: 'تواصل معنا',
                            subtitle: 'نحن هنا للمساعدة',
                            iconColor: colors.tealColor,
                            iconBgColor: colors.tealColor,
                            onTap: () {},
                          ),
                          ProfileMenuItemWidget(
                            icon: Icons.quiz_outlined,
                            title: 'الأسئلة الشائعة',
                            iconColor: colors.tealColor,
                            iconBgColor: colors.tealColor,
                            onTap: () {},
                          ),
                        ],
                      ),
                      ProfileMenuSectionWidget(
                        title: 'عن التطبيق',
                        items: [
                          ProfileMenuItemWidget(
                            icon: Icons.info_outline_rounded,
                            title: 'عن سوبلدنت',
                            iconColor: colors.secondary,
                            iconBgColor: colors.secondary,
                            onTap: () => _controller.onAboutApp(context),
                          ),
                          ProfileMenuItemWidget(
                            icon: Icons.description_outlined,
                            title: 'الشروط والأحكام',
                            iconColor: colors.secondary,
                            iconBgColor: colors.secondary,
                            onTap: () {},
                          ),
                          ProfileMenuItemWidget(
                            icon: Icons.privacy_tip_outlined,
                            title: 'سياسة الخصوصية',
                            iconColor: colors.secondary,
                            iconBgColor: colors.secondary,
                            onTap: () {},
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 0),
                        child: AppTextButton.maxCustom(
                          text: 'تسجيل الخروج',
                          bgColor: colors.dangerColor.withValues(alpha: 0.1),
                          txtColor: colors.dangerColor,
                          onPressed: () => _controller.onLogout(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
