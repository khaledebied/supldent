part of '../search_page_imports.dart';

class _SearchBarWidget extends StatefulWidget {
  final TextEditingController textController;
  final FocusNode focusNode;
  final String hintText;
  final VoidCallback onClear;

  const _SearchBarWidget({
    required this.textController,
    required this.focusNode,
    required this.hintText,
    required this.onClear,
  });

  @override
  State<_SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<_SearchBarWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    widget.focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (widget.focusNode.hasFocus) {
      _ctrl.forward();
    } else {
      _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChange);
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) {
        final t = _anim.value;
        final bg = Color.lerp(colors.greyWhite, colors.white, t)!;
        final iconColor =
            Color.lerp(colors.subTextGreyColor, colors.primary, t)!;
        final shadowOpacity = 0.10 * t;
        final borderOpacity = 0.35 * t;

        return Container(
          height: 44.h,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(
              color: colors.primary.withValues(alpha: borderOpacity),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withValues(alpha: shadowOpacity),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            children: [
              Icon(Icons.search_rounded, color: iconColor, size: 20.r),
              SizedBox(width: 9.w),
              Expanded(
                child: TextField(
                  controller: widget.textController,
                  focusNode: widget.focusNode,
                  textDirection: TextDirection.rtl,
                  style: AppTextStyle.s14_w400(color: colors.textColor),
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintTextDirection: TextDirection.rtl,
                    hintStyle:
                        AppTextStyle.s13_w400(color: colors.subTextGreyColor),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: widget.textController,
                builder: (_, value, __) => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 160),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: value.text.isEmpty
                      ? const SizedBox.shrink()
                      : GestureDetector(
                          key: const ValueKey('x'),
                          onTap: widget.onClear,
                          child: Container(
                            width: 20.r,
                            height: 20.r,
                            decoration: BoxDecoration(
                              color:
                                  colors.subTextGreyColor.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.close_rounded,
                                color: colors.subTextGreyColor, size: 11.r),
                          ),
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
