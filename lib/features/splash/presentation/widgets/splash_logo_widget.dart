import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/res.dart';

class SplashLogoWidget extends StatefulWidget {
  const SplashLogoWidget({super.key});

  @override
  State<SplashLogoWidget> createState() => _SplashLogoWidgetState();
}

class _SplashLogoWidgetState extends State<SplashLogoWidget>
    with TickerProviderStateMixin {
  late final AnimationController _entrance;
  late final AnimationController _pulse;

  late final Animation<double> _scale;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();

    _scale = CurvedAnimation(parent: _entrance, curve: Curves.elasticOut);
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _entrance,
          curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
          parent: _entrance,
          curve: const Interval(0.0, 0.6, curve: Curves.easeOut)),
    );

    _entrance.forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo + pulse rings
              SizedBox(
                width: 200.r,
                height: 200.r,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Three staggered pulse rings
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (_, __) => Stack(
                        alignment: Alignment.center,
                        children: [
                          _PulseRing(
                              phase: _pulse.value, maxSize: 200.r),
                          _PulseRing(
                              phase: (_pulse.value + 0.33) % 1.0,
                              maxSize: 200.r),
                          _PulseRing(
                              phase: (_pulse.value + 0.66) % 1.0,
                              maxSize: 200.r),
                        ],
                      ),
                    ),
                    // Logo circle
                    Container(
                      width: 120.r,
                      height: 120.r,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.18),
                            blurRadius: 32,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Padding(
                          padding: EdgeInsets.all(14.r),
                          child: Image.asset(
                            Res.splashLogo,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 28.h),
              // App name
              Text(
                'Supldent',
                style: const AppTextStyle.s32_w700(color: Colors.white).copyWith(
                  letterSpacing: 2.0,
                ),
              ),
              SizedBox(height: 10.h),
              // Tagline
              Text(
                Translate.s.splashTagline,
                textAlign: TextAlign.center,
                style: AppTextStyle.s14_w400(
                  color: Colors.white.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PulseRing extends StatelessWidget {
  const _PulseRing({required this.phase, required this.maxSize});

  final double phase;
  final double maxSize;

  @override
  Widget build(BuildContext context) {
    final size = maxSize * (0.35 + 0.65 * phase);
    final opacity = ((1 - phase) * 0.28).clamp(0.0, 1.0);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: opacity),
          width: 1.5,
        ),
      ),
    );
  }
}
