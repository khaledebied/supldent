import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/theme/colors/app_dark_colors.dart';
import 'package:flutter_tdd/core/theme/colors/app_light_colors.dart';

abstract class AppColors {
  static final AppDarkColors _dark = AppDarkColors();
  static final AppLightColors _light = AppLightColors();

  static AppColors get fixedColors => _light;

  static AppColors get noContextInstance =>
      getIt.get<GlobalContext>().context().read<DeviceCubit>().state.model.themeMode ==
              AdaptiveThemeMode.dark
          ? _dark
          : _light;

  static AppColors of(BuildContext context) =>
      context.read<DeviceCubit>().state.model.themeMode == AdaptiveThemeMode.dark
          ? _dark
          : _light;

  // ── Primary ───────────────────────────────────────────────────────────────
  Color get primary;
  Color get primaryLight;

  // ── Accent / Secondary ────────────────────────────────────────────────────
  Color get secondary;
  Color get tealColor;
  Color get accent;

  // ── Surfaces ──────────────────────────────────────────────────────────────
  Color get background;
  Color get white;
  Color get appBarColor;
  Color get greyWhite;

  // ── Text ──────────────────────────────────────────────────────────────────
  Color get textColor;
  Color get profileTextColor;
  Color get textGreyColor;
  Color get subTextGreyColor;
  Color get answerColor;

  // ── Utility ───────────────────────────────────────────────────────────────
  Color get black;
  Color get blackOpacity;
  Color get disableGray;
  Color get disableButton;

  // ── Semantic ──────────────────────────────────────────────────────────────
  Color get green;
  Color get dangerColor;

  // ── Snack bar ─────────────────────────────────────────────────────────────
  Color get snackBarGreenSuccess;
  Color get snackBarRedError;
  Color get snackBarYellowAlert;

  // ── Stock alert (surface-dependent) ──────────────────────────────────────
  Color get stockWarnBg;
  Color get stockWarnBorder;

  // ── Seller dashboard ──────────────────────────────────────────────────────
  Color get sellerOrange;
  Color get sellerOrangeDark;
  Color get sellerOrangeLight;
  Color get sellerAmberGradientStart;
  Color get sellerAmberGradientEnd;
  Color get sellerDeepOrange;
  Color get sellerPendingBannerStart;
  Color get sellerNavy;

  // ── Order status ──────────────────────────────────────────────────────────
  Color get orderStatusNew;
  Color get orderStatusConfirmed;
  Color get orderStatusProcessing;
  Color get orderStatusShipped;
  Color get orderStatusDelivered;
  Color get orderStatusCancelled;
}
