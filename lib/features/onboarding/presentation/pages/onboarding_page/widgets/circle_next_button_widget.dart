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
    return SizedBox(
      width: 58.r,
      height: 58.r,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 6,
          shadowColor: primaryColor.withValues(alpha: 0.40),
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
        ),
        child: Icon(
          isLast ? Icons.check_rounded : Icons.arrow_forward_rounded,
          color: Colors.white,
          size: 26.r,
        ),
      ),
    );
  }
}
