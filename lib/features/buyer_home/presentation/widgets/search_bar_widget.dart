import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class HomeSearchBarWidget extends StatefulWidget {
  final VoidCallback onTap;

  const HomeSearchBarWidget({super.key, required this.onTap});

  @override
  State<HomeSearchBarWidget> createState() => _HomeSearchBarWidgetState();
}

class _HomeSearchBarWidgetState extends State<HomeSearchBarWidget>
    with TickerProviderStateMixin {
  // ── Entrance animation ──────────────────────────────────────────────────────
  late final AnimationController _entranceCtrl;
  late final Animation<Offset> _slideAnim;
  late final Animation<double> _fadeAnim;

  // ── Hint text cycling ───────────────────────────────────────────────────────
  late final AnimationController _hintCtrl;
  late final Animation<double> _hintFade;
  Timer? _hintTimer;
  int _hintIndex = 0;

  // ── Press scale ─────────────────────────────────────────────────────────────
  late final AnimationController _pressCtrl;

  static const List<String> _hints = [
    'ابحث عن منتج أو ماركة...',
    'ابحث عن مواد الحشو والتركيب...',
    'ابحث عن تجهيزات طب الأسنان...',
    'ابحث عن أجهزة الأشعة السينية...',
  ];

  @override
  void initState() {
    super.initState();

    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOutCubic));
    _fadeAnim = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);

    _hintCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
      value: 1.0,
    );
    _hintFade = CurvedAnimation(parent: _hintCtrl, curve: Curves.easeInOut);

    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
      lowerBound: 0.96,
      upperBound: 1.0,
      value: 1.0,
    );

    _entranceCtrl.forward();
    _startHintCycle();
  }

  void _startHintCycle() {
    _hintTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      if (!mounted) return;
      await _hintCtrl.reverse();
      if (!mounted) return;
      setState(() => _hintIndex = (_hintIndex + 1) % _hints.length);
      _hintCtrl.forward();
    });
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _hintCtrl.dispose();
    _pressCtrl.dispose();
    _hintTimer?.cancel();
    super.dispose();
  }

  Future<void> _onTapDown(TapDownDetails _) async {
    await _pressCtrl.reverse();
  }

  void _onTapUp(TapUpDetails _) {
    _pressCtrl.forward();
    widget.onTap();
  }

  void _onTapCancel() => _pressCtrl.forward();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: ScaleTransition(
          scale: _pressCtrl,
          child: GestureDetector(
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,
            child: _SearchBarShell(
              colors: colors,
              hintFade: _hintFade,
              hintText: _hints[_hintIndex],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Shell (pure visual, no state) ───────────────────────────────────────────

class _SearchBarShell extends StatelessWidget {
  final AppColors colors;
  final Animation<double> hintFade;
  final String hintText;

  const _SearchBarShell({
    required this.colors,
    required this.hintFade,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54.h,
      // Gradient border: 1.5r outer container → inner white
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        gradient: LinearGradient(
          colors: [
            colors.primary.withValues(alpha: 0.45),
            colors.tealColor.withValues(alpha: 0.45),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.14),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.5),
      child: Container(
        decoration: BoxDecoration(
          color: colors.white,
          borderRadius: BorderRadius.circular(17.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          children: [
            // Gradient icon square
            Container(
              width: 34.r,
              height: 34.r,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.primary, colors.tealColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10.r),
                boxShadow: [
                  BoxShadow(
                    color: colors.primary.withValues(alpha: 0.30),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(Icons.search_rounded, color: Colors.white, size: 18.r),
            ),
            SizedBox(width: 12.w),
            // Animated cycling hint
            Expanded(
              child: FadeTransition(
                opacity: hintFade,
                child: Text(
                  hintText,
                  style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            // Vertical divider
            Container(
              width: 1.w,
              height: 22.h,
              color: colors.primary.withValues(alpha: 0.15),
            ),
            SizedBox(width: 10.w),
            // Filter icon
            Icon(
              Icons.tune_rounded,
              color: colors.primary.withValues(alpha: 0.55),
              size: 19.r,
            ),
          ],
        ),
      ),
    );
  }
}
