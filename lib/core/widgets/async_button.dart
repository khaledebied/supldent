import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';

/// Button that manages its own loading state while the [onPressed] future runs.
/// Matches the visual style of [AppTextButton] — pill shape (radius 30),
/// height 45.h, s16_w500 text, ClipRRect clipping.
///
/// Use this for any button that calls an async operation (API, file I/O, etc.).
/// While loading: label swaps to a spinner, taps are blocked, opacity drops to 45%.
/// [enabled] handles external domain-level disabling (e.g. form not valid).
/// Do NOT add isLoading to the cubit/state when using this widget.
class AsyncButton extends StatefulWidget {
  final String text;
  final Future<void> Function()? onPressed;
  final Color bgColor;
  final Color txtColor;
  final bool enabled;
  final double height;
  final double? width;
  final double? textSize;

  const AsyncButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.bgColor,
    required this.txtColor,
    this.enabled = true,
    this.height = 45,
    this.width,
    this.textSize,
  });

  @override
  State<AsyncButton> createState() => _AsyncButtonState();
}

class _AsyncButtonState extends State<AsyncButton> {
  bool _isLoading = false;

  Future<void> _handlePress() async {
    if (_isLoading || !widget.enabled || widget.onPressed == null) return;
    setState(() => _isLoading = true);
    try {
      await widget.onPressed!();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.enabled && !_isLoading;

    return ClipRRect(
      borderRadius: BorderRadius.circular(Dimens.buttonBorderRadius).r,
      child: BouncingWidget(
        enable: isActive,
        child: GestureDetector(
          onTap: isActive ? _handlePress : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: widget.width ?? double.maxFinite,
            height: widget.height.h,
            color: isActive
                ? widget.bgColor
                : widget.bgColor.withValues(alpha: 0.45),
            alignment: Alignment.center,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: _isLoading
                  ? SizedBox(
                      key: const ValueKey('loader'),
                      width: 22.r,
                      height: 22.r,
                      child: CircularProgressIndicator(
                        color: widget.txtColor,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(
                      key: const ValueKey('label'),
                      widget.text,
                      style: AppTextStyle.s16_w500(color: widget.txtColor)
                          .copyWith(fontSize: widget.textSize),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
