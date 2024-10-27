part of'profile_widgets_imports.dart';
class UserInfoCardWidget extends StatelessWidget {
  const UserInfoCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.userInfoIcon,
      text: "البيانات الشخصية",
      onTap: () => AutoRouter.of(context).push(const ProfileDetailsRoute()),
    );
  }
}
