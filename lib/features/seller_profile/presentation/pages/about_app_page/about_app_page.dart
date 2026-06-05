part of 'about_app_page_imports.dart';

@RoutePage()
class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(title: 'عن التطبيق'),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 32.h),
        children: [
          Center(
            child: Container(
              width: 90.r,
              height: 90.r,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.sellerOrangeDark, colors.sellerOrangeLight],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(22.r),
                boxShadow: [
                  BoxShadow(
                    color: colors.sellerOrange.withValues(alpha: 0.3),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(
                Icons.medical_services_outlined,
                size: 44.r,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'سوبلدنت',
            style: AppTextStyle.s22_w700(color: colors.textColor),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 6.h),
          Text(
            'الإصدار 1.0.0',
            style: AppTextStyle.s13_w400(color: colors.subTextGreyColor),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          Text(
            'منصة سوبلدنت هي وجهتك الشاملة لمنتجات طب الأسنان. نربط الموردين بالأطباء والعيادات بكل سهولة وأمان.',
            style: AppTextStyle.s14_w400(color: colors.textGreyColor),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32.h),
          _buildDivider(colors),
          _AboutRow(
            icon: Icons.verified_outlined,
            title: 'جودة مضمونة',
            subtitle: 'جميع الموردين معتمدون وتم التحقق منهم',
            colors: colors,
          ),
          _buildDivider(colors),
          _AboutRow(
            icon: Icons.support_agent_outlined,
            title: 'دعم متواصل',
            subtitle: 'فريق دعم متاح على مدار الساعة',
            colors: colors,
          ),
          _buildDivider(colors),
          _AboutRow(
            icon: Icons.security_outlined,
            title: 'معاملات آمنة',
            subtitle: 'حماية كاملة لبياناتك ومعاملاتك',
            colors: colors,
          ),
          _buildDivider(colors),
          SizedBox(height: 24.h),
          Text(
            '© 2024 سوبلدنت. جميع الحقوق محفوظة.',
            style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(AppColors colors) {
    return Divider(height: 1, color: colors.greyWhite);
  }
}

class _AboutRow extends StatelessWidget {
  const _AboutRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.colors,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: colors.sellerOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: colors.sellerOrange, size: 22.r),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: AppTextStyle.s14_w700(color: colors.textColor)),
                SizedBox(height: 3.h),
                Text(subtitle,
                    style: AppTextStyle.s12_w400(
                        color: colors.subTextGreyColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
