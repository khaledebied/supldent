part of 'profile_widgets_imports.dart';

class LogoutBtnWidget extends StatelessWidget {
  const LogoutBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.25),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(15).w,
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.circular(30).r,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            Res.signOut,
            scale: 3,
          ),
          Gaps.hGap10,
          Text(
            "خروج",
            style: AppTextStyle.s14_w500(color: context.colors.dangerColor),
          ),
        ],
      ),
    );
  }
}
