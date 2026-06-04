import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class OnboardingSlideWidget extends StatefulWidget {
  const OnboardingSlideWidget({super.key, required this.slideIndex});

  final int slideIndex;

  @override
  State<OnboardingSlideWidget> createState() => _OnboardingSlideWidgetState();
}

class _OnboardingSlideWidgetState extends State<OnboardingSlideWidget>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _floatController;

  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;
  late Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _scaleAnim = CurvedAnimation(
      parent: _mainController,
      curve: Curves.elasticOut,
    );

    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _mainController, curve: Curves.easeIn),
    );

    _floatAnim = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _mainController.forward();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return FadeTransition(
      opacity: _fadeAnim,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedBuilder(
          animation: _floatAnim,
          builder: (_, child) => Transform.translate(
            offset: Offset(0, _floatAnim.value),
            child: child,
          ),
          child: _buildSlide(colors),
        ),
      ),
    );
  }

  Widget _buildSlide(AppColors colors) {
    switch (widget.slideIndex) {
      case 0:
        return _Slide1(colors: colors, floatController: _floatController);
      case 1:
        return _Slide2(colors: colors, floatController: _floatController);
      case 2:
        return _Slide3(colors: colors, floatController: _floatController);
      default:
        return const SizedBox.shrink();
    }
  }
}

// ── Slide 1 — "كل منتجات الأسنان في مكان واحد" ──────────────────────────────
// Central tooth + orbiting dental product icons

class _Slide1 extends StatefulWidget {
  final AppColors colors;
  final AnimationController floatController;
  const _Slide1({required this.colors, required this.floatController});

  @override
  State<_Slide1> createState() => _Slide1State();
}

class _Slide1State extends State<_Slide1> with SingleTickerProviderStateMixin {
  late AnimationController _orbitController;

  @override
  void initState() {
    super.initState();
    _orbitController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _orbitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.colors;
    return SizedBox(
      height: 280.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background glow circle
          Container(
            width: 200.r,
            height: 200.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.primary.withValues(alpha: 0.08),
            ),
          ),

          // Orbiting product icons
          AnimatedBuilder(
            animation: _orbitController,
            builder: (_, __) {
              return SizedBox(
                width: 240.r,
                height: 240.r,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ..._buildOrbitIcons(c),
                  ],
                ),
              );
            },
          ),

          // Central tooth
          Container(
            width: 100.r,
            height: 100.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.white,
              boxShadow: [
                BoxShadow(
                  color: c.primary.withValues(alpha: 0.18),
                  blurRadius: 20,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Icon(
              Icons.medical_services_rounded,
              size: 52.r,
              color: c.primary,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildOrbitIcons(AppColors c) {
    final icons = [
      Icons.vaccines_rounded,
      Icons.clean_hands_rounded,
      Icons.health_and_safety_rounded,
      Icons.science_rounded,
    ];
    final colors = [c.tealColor, c.accent, c.green, c.primary];
    const radius = 100.0;

    return List.generate(icons.length, (i) {
      final angle =
          _orbitController.value * 2 * math.pi + (i * math.pi / 2);
      final x = math.cos(angle) * radius;
      final y = math.sin(angle) * radius;
      return Transform.translate(
        offset: Offset(x, y),
        child: Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors[i].withValues(alpha: 0.15),
            border: Border.all(color: colors[i].withValues(alpha: 0.4)),
          ),
          child: Icon(icons[i], size: 20.r, color: colors[i]),
        ),
      );
    });
  }
}

// ── Slide 2 — "تتبع طلبك لحد ما يوصلك" ──────────────────────────────────────
// Animated delivery truck moving on a track

class _Slide2 extends StatefulWidget {
  final AppColors colors;
  final AnimationController floatController;
  const _Slide2({required this.colors, required this.floatController});

  @override
  State<_Slide2> createState() => _Slide2State();
}

class _Slide2State extends State<_Slide2> with SingleTickerProviderStateMixin {
  late AnimationController _truckController;
  late Animation<double> _truckAnim;

  @override
  void initState() {
    super.initState();
    _truckController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _truckAnim = Tween<double>(begin: -40, end: 40).animate(
      CurvedAnimation(parent: _truckController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _truckController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.colors;
    return SizedBox(
      height: 280.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Truck animation
          AnimatedBuilder(
            animation: _truckAnim,
            builder: (_, child) => Transform.translate(
              offset: Offset(_truckAnim.value, 0),
              child: child,
            ),
            child: Container(
              width: 110.r,
              height: 110.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: c.tealColor.withValues(alpha: 0.12),
              ),
              child: Icon(
                Icons.local_shipping_rounded,
                size: 58.r,
                color: c.tealColor,
              ),
            ),
          ),

          SizedBox(height: 16.h),

          // Track line with dots
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32.w),
            child: Row(
              children: [
                _TrackDot(color: c.green, filled: true),
                Expanded(child: _TrackLine(color: c.tealColor)),
                _TrackDot(color: c.tealColor, filled: true),
                Expanded(child: _TrackLine(color: c.disableGray)),
                _TrackDot(color: c.disableGray, filled: false),
              ],
            ),
          ),

          SizedBox(height: 12.h),

          // Step labels
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StepLabel(label: 'تم الطلب', color: c.green),
                _StepLabel(label: 'في الطريق', color: c.tealColor),
                _StepLabel(label: 'تم التسليم', color: c.disableGray),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackDot extends StatelessWidget {
  final Color color;
  final bool filled;
  const _TrackDot({required this.color, required this.filled});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16.r,
      height: 16.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? color : Colors.transparent,
        border: Border.all(color: color, width: 2),
      ),
    );
  }
}

class _TrackLine extends StatelessWidget {
  final Color color;
  const _TrackLine({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(height: 2.h, color: color);
  }
}

class _StepLabel extends StatelessWidget {
  final String label;
  final Color color;
  const _StepLabel({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}

// ── Slide 3 — "موردين موثوقين ومنتجات أصلية" ─────────────────────────────────
// Animated shield with check + star rating

class _Slide3 extends StatefulWidget {
  final AppColors colors;
  final AnimationController floatController;
  const _Slide3({required this.colors, required this.floatController});

  @override
  State<_Slide3> createState() => _Slide3State();
}

class _Slide3State extends State<_Slide3> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.93, end: 1.07).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.colors;
    return SizedBox(
      height: 280.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Pulsing shield
          ScaleTransition(
            scale: _pulseAnim,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow ring
                Container(
                  width: 140.r,
                  height: 140.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: c.green.withValues(alpha: 0.1),
                  ),
                ),
                // Shield icon
                Container(
                  width: 108.r,
                  height: 108.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: c.green.withValues(alpha: 0.15),
                  ),
                  child: Icon(
                    Icons.verified_rounded,
                    size: 64.r,
                    color: c.green,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 24.h),

          // Star rating row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (i) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                child: Icon(
                  Icons.star_rounded,
                  size: 28.r,
                  color: i < 4 ? c.accent : c.accent.withValues(alpha: 0.35),
                ),
              );
            }),
          ),

          SizedBox(height: 8.h),

          Text(
            'موردين معتمدون ✓',
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: c.green,
            ),
          ),
        ],
      ),
    );
  }
}
