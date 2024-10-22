part of 'profile_widgets_imports.dart';

class TermsPrivacyWidget extends StatelessWidget {
  const TermsPrivacyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "الشروط و الاحكام وسياسة الخصوصية",
        style: AppTextStyle.s11_w500(
          color: context.colors.primaryLight,
        ).copyWith(
          decoration: TextDecoration.underline,
          decorationColor: context.colors.primaryLight,
        ),
      ),
    );
  }
}
