part of 'app_settings_page_imports.dart';

class AppSettingsPageController {
  void setLanguage(BuildContext context, String langCode) {
    context.read<DeviceCubit>().updateLanguage(Locale(langCode));
  }

  void setLightTheme(BuildContext context) {
    AdaptiveTheme.of(context).setLight();
    context
        .read<DeviceCubit>()
        .updateThemeMode(AdaptiveThemeMode.light);
  }

  void setDarkTheme(BuildContext context) {
    AdaptiveTheme.of(context).setDark();
    context
        .read<DeviceCubit>()
        .updateThemeMode(AdaptiveThemeMode.dark);
  }

  void setSystemTheme(BuildContext context) {
    AdaptiveTheme.of(context).setSystem();
    context
        .read<DeviceCubit>()
        .updateThemeMode(AdaptiveThemeMode.system);
  }
}
