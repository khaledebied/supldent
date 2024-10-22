part of'profile_details_widgets_imports.dart';
class ProfileDetailsWidget extends StatelessWidget {
  const ProfileDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomEmptyCard(
      child: Column(
        children: [
          const CustomProfileDetailsCard(title: "رقم الجوال", subTitle: "966368291093"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "تاريخ الميلاد", subTitle: "09/10/2019"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "الحالة الاجتماعية", subTitle: "غير متزوج"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "السكن", subTitle: "ملك"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "مصدر الدخل", subTitle: "قطاع خاص"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "الراتب", subTitle: "5362 ريال"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "تاريخ نزول الراتب", subTitle: "29"),
          Gaps.vGap20,
          const CustomProfileDetailsCard(title: "إجمالي المصاريف الشهرية", subTitle: "5362 ريال"),
        ],
      ),
    );
  }
}
