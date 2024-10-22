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
        Container(
          padding: const EdgeInsets.all(6).h,
          decoration: BoxDecoration(
            color: context.colors.white,
            borderRadius: BorderRadius.circular(24).r,
          ),
          child: SvgPicture.asset(Res.notification),
        ),
      ],
    );
  }
}
