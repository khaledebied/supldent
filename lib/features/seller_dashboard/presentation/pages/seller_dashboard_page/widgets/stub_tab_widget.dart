part of 'seller_dashboard_page_widgets_imports.dart';

class StubTabWidget extends StatelessWidget {
  const StubTabWidget({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: AppTextStyle.s18_w700(color: AppColors.of(context).textColor),
      ),
    );
  }
}
