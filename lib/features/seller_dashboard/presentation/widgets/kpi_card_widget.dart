import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

class KpiCardWidget extends StatefulWidget {
  final Color bgColor;
  final String label;
  final String value;
  final String? subLabel;
  final String? trendText;
  final bool trendUp;
  final bool isPulsing;
  final Color? textColor;

  const KpiCardWidget({
    super.key,
    required this.bgColor,
    required this.label,
    required this.value,
    this.subLabel,
    this.trendText,
    this.trendUp = true,
    this.isPulsing = false,
    this.textColor,
  });

  @override
  State<KpiCardWidget> createState() => _KpiCardWidgetState();
}

class _KpiCardWidgetState extends State<KpiCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (widget.isPulsing) _controller.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(KpiCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPulsing && !oldWidget.isPulsing) {
      _controller.repeat(reverse: true);
    } else if (!widget.isPulsing && oldWidget.isPulsing) {
      _controller.stop();
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textCol = widget.textColor ?? Colors.white;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: widget.bgColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        // start = RIGHT in RTL — all card content right-aligned
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Label row: label on the right, trend badge on the left
          Row(
            children: [
              if (widget.trendText != null)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.trendText!,
                        style: AppTextStyle.s10_w400(color: textCol),
                      ),
                      SizedBox(width: 2.w),
                      Icon(
                        widget.trendUp
                            ? Icons.arrow_upward_rounded
                            : Icons.arrow_downward_rounded,
                        color: textCol,
                        size: 10.r,
                      ),
                    ],
                  ),
                ),
              const Spacer(),
              Text(
                widget.label,
                style: AppTextStyle.s12_w400(
                    color: textCol.withValues(alpha: 0.85)),
                textAlign: TextAlign.start,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),

          // Value — large number, right-aligned (start in RTL)
          widget.isPulsing
              ? ScaleTransition(
                  scale: _scaleAnimation,
                  child: Text(
                    widget.value,
                    style: AppTextStyle.s20_w700(color: textCol),
                    textAlign: TextAlign.start,
                  ),
                )
              : Text(
                  widget.value,
                  style: AppTextStyle.s20_w700(color: textCol),
                  textAlign: TextAlign.start,
                ),

          // Sub-label
          if (widget.subLabel != null)
            Text(
              widget.subLabel!,
              style: AppTextStyle.s11_w400(
                  color: textCol.withValues(alpha: 0.75)),
              textAlign: TextAlign.start,
            ),
        ],
      ),
    );
  }
}
