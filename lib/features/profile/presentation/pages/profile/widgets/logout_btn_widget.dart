part of 'profile_widgets_imports.dart';

class LogoutBtnWidget extends StatelessWidget {
  const LogoutBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => AppBottomSheets.showCustomErrorSheet(
          Padding(
            padding: const EdgeInsets.only(bottom: 15).w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: () => AutoRouter.of(context).push(const EnterPhoneRoute()),
                  child: Text(
                    "نعم",
                    style: AppTextStyle.s17_w700(
                      color: context.colors.dangerColor,
                    ),
                  ),
                ),
                Container(
                  height: 40,
                  width: 1,
                  color: context.colors.greyWhite,
                ),
                InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  child: Text(
                    "لا",
                    style: AppTextStyle.s17_w500(
                      color: context.colors.subTextGreyColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          context: context,
          errorTitle: "هل انت متأكد من رغبتك في تسجيل الخروج؟"),
      child: Container(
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
      ),
    );
  }
}
