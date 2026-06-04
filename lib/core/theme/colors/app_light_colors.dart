import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class AppLightColors extends AppColors {
  // ── Primary ───────────────────────────────────────────────────────────────
  @override
  Color get primary => const Color(0xFF1E88E5);

  @override
  Color get primaryLight => const Color(0xFF1565C0);

  // ── Accent / Secondary ────────────────────────────────────────────────────
  @override
  Color get secondary => const Color(0xFF26C6DA);

  @override
  Color get tealColor => const Color(0xFF26C6DA);

  @override
  Color get accent => const Color(0xFFFFB300);

  // ── Surfaces ──────────────────────────────────────────────────────────────
  @override
  Color get background => const Color(0xFFF8FBFF);

  @override
  Color get white => const Color(0xFFFFFFFF);

  @override
  Color get appBarColor => const Color(0xFF1E88E5);

  @override
  Color get greyWhite => Colors.grey.withValues(alpha: 0.2);

  // ── Text ──────────────────────────────────────────────────────────────────
  @override
  Color get textColor => const Color(0xFF1A2B4A);

  @override
  Color get profileTextColor => const Color(0xFF1A2B4A);

  @override
  Color get textGreyColor => const Color(0xFF8FA3BF);

  @override
  Color get subTextGreyColor => const Color(0xFF64748B);

  @override
  Color get answerColor => const Color(0xFF64748B);

  // ── Utility ───────────────────────────────────────────────────────────────
  @override
  Color get black => Colors.black;

  @override
  Color get blackOpacity => Colors.black45;

  @override
  Color get disableGray => const Color(0xFFCBCBCB);

  @override
  Color get disableButton => const Color(0xFF90CAF9);

  // ── Semantic ──────────────────────────────────────────────────────────────
  @override
  Color get green => const Color(0xFF43A047);

  @override
  Color get dangerColor => const Color(0xFFE53935);

  // ── Snack bar ─────────────────────────────────────────────────────────────
  @override
  Color get snackBarGreenSuccess => const Color(0xFF43A047);

  @override
  Color get snackBarRedError => const Color(0xFFE53935);

  @override
  Color get snackBarYellowAlert => const Color(0xFFFFB300);

  // ── Stock alert ───────────────────────────────────────────────────────────
  @override
  Color get stockWarnBg => const Color(0xFFFFF8E1);

  @override
  Color get stockWarnBorder => const Color(0xFFFFE082);

  // ── Seller dashboard ──────────────────────────────────────────────────────
  @override
  Color get sellerOrange => const Color(0xFFE67E22);

  @override
  Color get sellerOrangeDark => const Color(0xFFD35400);

  @override
  Color get sellerOrangeLight => const Color(0xFFF39C12);

  @override
  Color get sellerAmberGradientStart => const Color(0xFFFFA000);

  @override
  Color get sellerAmberGradientEnd => const Color(0xFFFF6F00);

  @override
  Color get sellerDeepOrange => const Color(0xFFE65100);

  @override
  Color get sellerPendingBannerStart => const Color(0xFFFF8F00);

  @override
  Color get sellerNavy => const Color(0xFF1A2B4A);

  // ── Order status ──────────────────────────────────────────────────────────
  @override
  Color get orderStatusNew => sellerOrange;

  @override
  Color get orderStatusConfirmed => const Color(0xFF26C6DA);

  @override
  Color get orderStatusProcessing => const Color(0xFF5C6BC0);

  @override
  Color get orderStatusShipped => const Color(0xFF1565C0);

  @override
  Color get orderStatusDelivered => snackBarGreenSuccess;

  @override
  Color get orderStatusCancelled => snackBarRedError;
}
