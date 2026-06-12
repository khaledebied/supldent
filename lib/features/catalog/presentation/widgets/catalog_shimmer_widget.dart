import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';

class CatalogShimmerWidget extends StatefulWidget {
  const CatalogShimmerWidget({super.key});

  @override
  State<CatalogShimmerWidget> createState() => _CatalogShimmerWidgetState();
}

class _CatalogShimmerWidgetState extends State<CatalogShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _animation = Tween<double>(begin: -1.5, end: 2.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return GridView.builder(
      padding: EdgeInsets.all(16.r),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 12.h,
        mainAxisExtent: 262.h,
      ),
      itemCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, __) => _ShimmerCard(
        animation: _animation,
        colors: colors,
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  final Animation<double> animation;
  final AppColors colors;

  const _ShimmerCard({required this.animation, required this.colors});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) {
        return Container(
          decoration: BoxDecoration(
            color: colors.white,
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(14.r)),
                child: _shimmerBox(125.h, double.infinity, colors),
              ),
              Padding(
                padding: EdgeInsets.all(10.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _shimmerBox(12.h, double.infinity, colors),
                    SizedBox(height: 6.h),
                    _shimmerBox(10.h, 80.w, colors),
                    SizedBox(height: 8.h),
                    _shimmerBox(10.h, 60.w, colors),
                    SizedBox(height: 10.h),
                    _shimmerBox(30.h, double.infinity, colors,
                        radius: 8),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _shimmerBox(double height, double width, AppColors colors,
      {double radius = 6}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius.r),
        gradient: LinearGradient(
          begin: const Alignment(-1.5, 0),
          end: const Alignment(2.5, 0),
          stops: const [0.1, 0.5, 0.9],
          colors: [
            colors.greyWhite,
            colors.background,
            colors.greyWhite,
          ],
        ),
      ),
    );
  }
}
