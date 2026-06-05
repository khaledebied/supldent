part of 'seller_inventory_page_widgets_imports.dart';

class AlertSettingsSectionWidget extends StatelessWidget {
  final GenericBloc<double> thresholdCubit;
  final GenericBloc<bool> autoHideCubit;
  final ValueChanged<double> onThresholdChanged;
  final ValueChanged<bool> onAutoHideToggle;

  const AlertSettingsSectionWidget({
    super.key,
    required this.thresholdCubit,
    required this.autoHideCubit,
    required this.onThresholdChanged,
    required this.onAutoHideToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.notifications_outlined,
                color: colors.sellerOrange,
                size: 20.r,
              ),
              SizedBox(width: 8.w),
              Text(
                'إعدادات التنبيه',
                style: AppTextStyle.s14_w700(color: colors.textColor),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          BlocBuilder<GenericBloc<double>, GenericState<double>>(
            bloc: thresholdCubit,
            builder: (context, state) {
              final value = state.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'حد التنبيه للمخزون المنخفض',
                        style: AppTextStyle.s12_w500(color: colors.textColor),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: colors.sellerOrange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          '${value.toInt()} وحدة',
                          style: AppTextStyle.s12_w700(
                              color: colors.sellerOrange),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: colors.sellerOrange,
                      thumbColor: colors.sellerOrange,
                      inactiveTrackColor:
                          colors.sellerOrange.withValues(alpha: 0.2),
                      overlayColor:
                          colors.sellerOrange.withValues(alpha: 0.15),
                    ),
                    child: Slider(
                      value: value,
                      min: 1,
                      max: 50,
                      divisions: 49,
                      onChanged: onThresholdChanged,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '١ وحدة',
                        style: AppTextStyle.s10_w400(
                            color: colors.subTextGreyColor),
                      ),
                      Text(
                        '٥٠ وحدة',
                        style: AppTextStyle.s10_w400(
                            color: colors.subTextGreyColor),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          SizedBox(height: 16.h),
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: autoHideCubit,
            builder: (context, state) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'إخفاء المنتجات عند النفاد تلقائياً',
                          style:
                              AppTextStyle.s12_w500(color: colors.textColor),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'يُخفى المنتج من المتجر عند وصول الكمية إلى صفر',
                          style: AppTextStyle.s10_w400(
                              color: colors.subTextGreyColor),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: state.data,
                    onChanged: onAutoHideToggle,
                    activeTrackColor: colors.sellerOrange,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
