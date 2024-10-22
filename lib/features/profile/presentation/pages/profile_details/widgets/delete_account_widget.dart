part of 'profile_details_widgets_imports.dart';

class DeleteAccountWidget extends StatelessWidget {
  const DeleteAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "حذف الحساب",
        style: AppTextStyle.s14_w500(color: context.colors.dangerColor),
      ),
    );
  }
}
