part of 'notifications_settings_page_imports.dart';

@RoutePage()
class NotificationsSettingsPage extends StatefulWidget {
  const NotificationsSettingsPage({super.key});

  @override
  State<NotificationsSettingsPage> createState() =>
      _NotificationsSettingsPageState();
}

class _NotificationsSettingsPageState
    extends State<NotificationsSettingsPage> {
  late final NotificationsSettingsPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = NotificationsSettingsPageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(title: 'الإشعارات'),
      body: BlocBuilder<GenericBloc<_NotificationPrefs>,
          GenericState<_NotificationPrefs>>(
        bloc: _controller.prefsCubit,
        builder: (context, state) {
          final prefs = state.data;
          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  children: [
                    _SectionCard(
                      colors: colors,
                      title: 'الطلبات',
                      items: [
                        _ToggleItem(
                          icon: Icons.shopping_bag_outlined,
                          title: 'الطلبات الجديدة',
                          subtitle: 'تنبيه عند وصول طلب جديد',
                          value: prefs.newOrders,
                          onChanged: _controller.toggleNewOrders,
                          colors: colors,
                        ),
                        _ToggleItem(
                          icon: Icons.update_rounded,
                          title: 'تحديثات الطلبات',
                          subtitle: 'تغييرات حالة الطلبات الحالية',
                          value: prefs.orderUpdates,
                          onChanged: _controller.toggleOrderUpdates,
                          colors: colors,
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    _SectionCard(
                      colors: colors,
                      title: 'المخزون والعروض',
                      items: [
                        _ToggleItem(
                          icon: Icons.inventory_outlined,
                          title: 'تنبيهات المخزون',
                          subtitle: 'عند انخفاض المخزون',
                          value: prefs.stockAlerts,
                          onChanged: _controller.toggleStockAlerts,
                          colors: colors,
                        ),
                        _ToggleItem(
                          icon: Icons.local_offer_outlined,
                          title: 'العروض والتخفيضات',
                          subtitle: 'آخر العروض والأخبار',
                          value: prefs.promotions,
                          onChanged: _controller.togglePromotions,
                          colors: colors,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                child: AsyncButton(
                  text: 'حفظ الإعدادات',
                  bgColor: colors.sellerOrange,
                  txtColor: Colors.white,
                  onPressed: () => _controller.onSave(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.colors,
    required this.title,
    required this.items,
  });

  final AppColors colors;
  final String title;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 4.w, bottom: 8.h),
          child: Text(
            title,
            style: AppTextStyle.s12_w500(color: colors.subTextGreyColor),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              for (int i = 0; i < items.length; i++) ...[
                items[i],
                if (i < items.length - 1)
                  Divider(
                    indent: 68.w,
                    endIndent: 16.w,
                    height: 1,
                    color: colors.greyWhite,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ToggleItem extends StatelessWidget {
  const _ToggleItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    required this.colors,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: colors.sellerOrange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: colors.sellerOrange, size: 20.r),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyle.s14_w500(color: colors.textColor),
                ),
                SizedBox(height: 2.h),
                Text(
                  subtitle,
                  style: AppTextStyle.s12_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: colors.sellerOrange,
            activeThumbColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
