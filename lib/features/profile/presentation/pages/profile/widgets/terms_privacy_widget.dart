part of 'profile_widgets_imports.dart';

class TermsPrivacyWidget extends StatelessWidget {
  const TermsPrivacyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => AppBottomSheets.showScrollableBody(
        context: context,
        builder: (context) => Container(
          height: MediaQuery.of(context).size.height * 0.9,
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.symmetric(horizontal: 15).w,
          child: Text(
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
            style: AppTextStyle.s14_w500(color: context.colors.subTextGreyColor),
          ),
        ),
      ),
      child: Center(
        child: Text(
          "الشروط و الاحكام وسياسة الخصوصية",
          style: AppTextStyle.s11_w500(
            color: context.colors.primaryLight,
          ).copyWith(
            decoration: TextDecoration.underline,
            decorationColor: context.colors.primaryLight,
          ),
        ),
      ),
    );
  }
}
