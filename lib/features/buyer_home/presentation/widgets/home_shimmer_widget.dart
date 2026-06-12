import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';

class HomeShimmerWidget extends StatelessWidget {
  const HomeShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return BaseShimmerWidget(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            // Banner shimmer
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _ShimmerBox(
                width: double.infinity,
                height: 184.h,
                radius: 14.r,
                colors: colors,
              ),
            ),
            SizedBox(height: 16.h),
            // Categories shimmer
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _ShimmerBox(
                  width: 80.w, height: 16.h, radius: 4.r, colors: colors),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              height: 110.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: 6,
                separatorBuilder: (_, __) => SizedBox(width: 10.w),
                itemBuilder: (_, __) => _ShimmerBox(
                  width: 80.w,
                  height: 110.h,
                  radius: 14.r,
                  colors: colors,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            // Deals shimmer
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _ShimmerBox(
                  width: 120.w, height: 16.h, radius: 4.r, colors: colors),
            ),
            SizedBox(height: 12.h),
            SizedBox(
              height: 268.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: 3,
                separatorBuilder: (_, __) => SizedBox(width: 12.w),
                itemBuilder: (_, __) => _ShimmerBox(
                  width: 160.w,
                  height: 268.h,
                  radius: 14.r,
                  colors: colors,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            // Products grid shimmer
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _ShimmerBox(
                  width: 120.w, height: 16.h, radius: 4.r, colors: colors),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 12.h,
                  childAspectRatio: 0.62,
                ),
                itemCount: 6,
                itemBuilder: (_, __) => _ShimmerBox(
                  width: double.infinity,
                  height: double.infinity,
                  radius: 14.r,
                  colors: colors,
                ),
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;
  final AppColors colors;

  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.radius,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colors.greyWhite,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
