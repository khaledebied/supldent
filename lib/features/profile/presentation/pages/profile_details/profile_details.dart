part of 'profile_details_imports.dart';

@RoutePage(name: 'ProfileDetailsRoute')
class ProfileDetails extends StatefulWidget {
  const ProfileDetails({super.key});

  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const DefaultAppBar(title: "البيانات الشخصية"),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10).w,
        children: [
          const UserInfoWidget(),
          Gaps.vGap24,
          const ProfileDetailsWidget(),
          Gaps.vGap24,
          const ChangeEmailWidget(),
          Gaps.vGap24,
          const ChangePassWidget(),
          Gaps.vGap40,
          const DeleteAccountWidget(),
        ],
      ),
    );
  }
}
