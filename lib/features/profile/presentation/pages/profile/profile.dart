part of 'profile_imports.dart';

@RoutePage(name: 'ProfileRoute')
class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final ProfileController controller = ProfileController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colors.background,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10).w,
        children: [
          Gaps.vGap40,
          const ProfileHeaderWidget(),
          Gaps.vGap24,
          const UserInfoWidget(),
          Gaps.vGap24,
          CustomEmptyCard(
            child: Column(
              children: [
                const UserInfoCardWidget(),
                Gaps.vGap20,
                BiometricCardWidget(controller: controller),
                Gaps.vGap20,
                const BankAccountWidget(),
              ],
            ),
          ),
          Gaps.vGap10,
          CustomEmptyCard(
            child: Column(
              children: [
                const ShareAppWidget(),
                Gaps.vGap20,
                const RateAppWidget(),
              ],
            ),
          ),
          Gaps.vGap10,
          CustomEmptyCard(
            child: Column(
              children: [
                const ContactUsWidget(),
                Gaps.vGap20,
                const FaqWidget(),
                Gaps.vGap20,
                const AboutAppWidget(),
                Gaps.vGap20,
                const CertificateWidget(),
              ],
            ),
          ),
          Gaps.vGap32,
          const TermsPrivacyWidget(),
          Gaps.vGap32,
          const SocialMediaWidget(),
          Gaps.vGap32,
          const LogoutBtnWidget(),
          Gaps.vGap80,
        ],
      ),
    );
  }
}
