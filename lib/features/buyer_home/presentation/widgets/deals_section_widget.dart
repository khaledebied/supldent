import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/product_entity.dart';
import 'package:flutter_tdd/features/buyer_home/presentation/manager/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:flutter_tdd/core/widgets/product_card_widget.dart';

class DealsSectionWidget extends StatefulWidget {
  final List<ProductEntity> deals;
  final DateTime endTime;
  final Map<String, CartButtonState> cartStates;
  final ValueChanged<String> onCartTap;
  final ValueChanged<String> onFavoriteTap;

  const DealsSectionWidget({
    super.key,
    required this.deals,
    required this.endTime,
    required this.cartStates,
    required this.onCartTap,
    required this.onFavoriteTap,
  });

  @override
  State<DealsSectionWidget> createState() => _DealsSectionWidgetState();
}

class _DealsSectionWidgetState extends State<DealsSectionWidget> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _update();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _update());
  }

  void _update() {
    final diff = widget.endTime.difference(DateTime.now());
    if (mounted) {
      setState(() => _remaining = diff.isNegative ? Duration.zero : diff);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _pad(int n) => n.toString().padLeft(2, '0');

  String get _countdownText {
    final h = _remaining.inHours;
    final m = _remaining.inMinutes.remainder(60);
    final s = _remaining.inSeconds.remainder(60);
    return '${_pad(h)}:${_pad(m)}:${_pad(s)}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              // Gradient accent bar (matches SectionHeaderWidget)
              Container(
                width: 4.w,
                height: 22.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.dangerColor, const Color(0xFFFF7043)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                'عروض اليوم 🔥',
                style: AppTextStyle.s16_w700(color: colors.textColor),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: colors.dangerColor.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.timer_outlined,
                        color: colors.dangerColor, size: 11.r),
                    SizedBox(width: 4.w),
                    Text(
                      _countdownText,
                      style: AppTextStyle.s11_w500(color: colors.dangerColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 14.h),
        SizedBox(
          height: 230.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: widget.deals.length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (_, i) {
              final p = widget.deals[i];
              return SizedBox(
                width: 160.w,
                child: ProductCardWidget(
                  product: p,
                  cartState:
                      widget.cartStates[p.id] ?? CartButtonState.idle,
                  onTap: () {},
                  onCartTap: () => widget.onCartTap(p.id),
                  onFavoriteTap: () => widget.onFavoriteTap(p.id),
                  isCompact: true,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
