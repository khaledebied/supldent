part of 'profile_widgets_imports.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "الملف الشخصي",
          style: AppTextStyle.s20_w600(
            color: context.colors.primary,
          ),
        ),
        InkWell(
          onTap: () => AutoRouter.of(context).push(const NotificationsRoute()),
          child: const NotifyIconWidget(),
        ),
      ],
    );
  }
}
