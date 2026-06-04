import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DotIndicatorWidget extends StatelessWidget {
  const DotIndicatorWidget({
    super.key,
    required this.count,
    required this.currentIndex,
    required this.accentColor,
    required this.onTap,
  });

  final int count;
  final int currentIndex;
  final Color accentColor;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return GestureDetector(
          onTap: () => onTap(index),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            width: isActive ? 28.w : 8.w,
            height: 8.h,
            decoration: BoxDecoration(
              color: isActive
                  ? accentColor
                  : accentColor.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
        );
      }),
    );
  }
}
