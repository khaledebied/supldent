part of 'app_settings_page_imports.dart';

@RoutePage()
class AppSettingsPage extends StatefulWidget {
  const AppSettingsPage({super.key});

  @override
  State<AppSettingsPage> createState() => _AppSettingsPageState();
}

class _AppSettingsPageState extends State<AppSettingsPage> {
  final _controller = AppSettingsPageController();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(title: 'إعدادات التطبيق'),
      body: BlocBuilder<DeviceCubit, DeviceState>(
        builder: (context, deviceState) {
          final locale = deviceState.model.locale;
          final themeMode = deviceState.model.themeMode;

          return ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            children: [
              _buildSectionLabel('اللغة', colors),
              _buildCard(
                colors: colors,
                children: [
                  _ChoiceItem(
                    title: 'العربية',
                    subtitle: 'Arabic',
                    icon: Icons.language_rounded,
                    isSelected: locale.languageCode == 'ar',
                    onTap: () => _controller.setLanguage(context, 'ar'),
                    colors: colors,
                  ),
                  Divider(
                      indent: 68.w,
                      endIndent: 16.w,
                      height: 1,
                      color: colors.greyWhite),
                  _ChoiceItem(
                    title: 'الإنجليزية',
                    subtitle: 'English',
                    icon: Icons.language_rounded,
                    isSelected: locale.languageCode == 'en',
                    onTap: () => _controller.setLanguage(context, 'en'),
                    colors: colors,
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              _buildSectionLabel('المظهر', colors),
              _buildCard(
                colors: colors,
                children: [
                  _ChoiceItem(
                    title: 'فاتح',
                    subtitle: 'Light mode',
                    icon: Icons.light_mode_outlined,
                    isSelected: themeMode == AdaptiveThemeMode.light,
                    onTap: () => _controller.setLightTheme(context),
                    colors: colors,
                  ),
                  Divider(
                      indent: 68.w,
                      endIndent: 16.w,
                      height: 1,
                      color: colors.greyWhite),
                  _ChoiceItem(
                    title: 'داكن',
                    subtitle: 'Dark mode',
                    icon: Icons.dark_mode_outlined,
                    isSelected: themeMode == AdaptiveThemeMode.dark,
                    onTap: () => _controller.setDarkTheme(context),
                    colors: colors,
                  ),
                  Divider(
                      indent: 68.w,
                      endIndent: 16.w,
                      height: 1,
                      color: colors.greyWhite),
                  _ChoiceItem(
                    title: 'تلقائي',
                    subtitle: 'Follow system',
                    icon: Icons.brightness_auto_outlined,
                    isSelected: themeMode == AdaptiveThemeMode.system,
                    onTap: () => _controller.setSystemTheme(context),
                    colors: colors,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionLabel(String label, AppColors colors) {
    return Padding(
      padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
      child: Text(
        label,
        style: AppTextStyle.s12_w500(color: colors.subTextGreyColor),
      ),
    );
  }

  Widget _buildCard({required AppColors colors, required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _ChoiceItem extends StatelessWidget {
  const _ChoiceItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: (isSelected ? colors.sellerOrange : colors.disableGray)
                    .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                icon,
                color: isSelected ? colors.sellerOrange : colors.subTextGreyColor,
                size: 20.r,
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.s14_w500(
                      color: isSelected ? colors.sellerOrange : colors.textColor,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: colors.sellerOrange,
                size: 20.r,
              )
            else
              Icon(
                Icons.radio_button_unchecked_rounded,
                color: colors.disableGray,
                size: 20.r,
              ),
          ],
        ),
      ),
    );
  }
}
