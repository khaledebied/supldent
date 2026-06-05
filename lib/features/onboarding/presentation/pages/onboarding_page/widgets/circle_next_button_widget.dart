part of 'onboarding_page_widgets_imports.dart';

class CircleNextButtonWidget extends StatelessWidget {
  const CircleNextButtonWidget({
    super.key,
    required this.isLast,
    required this.primaryColor,
    required this.onPressed,
  });

  final bool isLast;
  final Color primaryColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 58.r,
      height: 58.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.38),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: animation,
            child: child,
          ),
          child: Icon(
            isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
            key: ValueKey(isLast),
            color: Colors.white,
            size: 26.r,
          ),
        ),
      ),
    );
  }
}
