import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/generic_cubit/generic_cubit.dart';
import 'package:flutter_tdd/core/theme/colors/app_colors.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/chart_point_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/chart_period_cubit/chart_period_cubit.dart';

class RevenueChartWidget extends StatelessWidget {
  final List<ChartPointEntity> chartData;
  final ChartPeriodCubit periodCubit;

  const RevenueChartWidget({
    super.key,
    required this.chartData,
    required this.periodCubit,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Header row
          Row(
            children: [
              BlocBuilder<ChartPeriodCubit, GenericState<ChartPeriod>>(
                bloc: periodCubit,
                builder: (ctx, state) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _PeriodChip(
                        label: '٩٠ يوم',
                        isActive: state.data == ChartPeriod.quarter,
                        onTap: () => periodCubit.setPeriod(ChartPeriod.quarter),
                        colors: colors,
                      ),
                      SizedBox(width: 6.w),
                      _PeriodChip(
                        label: '٣٠ يوم',
                        isActive: state.data == ChartPeriod.month,
                        onTap: () => periodCubit.setPeriod(ChartPeriod.month),
                        colors: colors,
                      ),
                      SizedBox(width: 6.w),
                      _PeriodChip(
                        label: '٧ أيام',
                        isActive: state.data == ChartPeriod.week,
                        onTap: () => periodCubit.setPeriod(ChartPeriod.week),
                        colors: colors,
                      ),
                    ],
                  );
                },
              ),
              const Spacer(),
              Text(
                'أداء المبيعات',
                style: AppTextStyle.s16_w700(color: colors.textColor),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Chart
          chartData.isEmpty
              ? SizedBox(
                  height: 180.h,
                  child: Center(
                    child: Text(
                      'لا توجد بيانات كافية',
                      style: AppTextStyle.s14_w400(
                          color: colors.subTextGreyColor),
                    ),
                  ),
                )
              : SizedBox(
                  height: 180.h,
                  child: _buildLineChart(colors),
                ),
        ],
      ),
    );
  }

  Widget _buildLineChart(AppColors colors) {
    final spots = chartData.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.amount);
    }).toList();

    final maxY = chartData
        .map((e) => e.amount)
        .reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: maxY * 1.2,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: maxY / 4,
          getDrawingHorizontalLine: (_) => FlLine(
            color: colors.disableGray.withValues(alpha: 0.4),
            strokeWidth: 1,
          ),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= chartData.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: EdgeInsets.only(top: 4.h),
                  child: Text(
                    chartData[idx].day,
                    style: AppTextStyle.s10_w400(
                        color: colors.subTextGreyColor),
                  ),
                );
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (List<LineBarSpot> touchedSpots) {
              return touchedSpots.map((spot) {
                return LineTooltipItem(
                  '${spot.y.toStringAsFixed(0)} ج.م',
                  AppTextStyle.s12_w600(color: Colors.white),
                );
              }).toList();
            },
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: colors.tealColor,
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) {
                final isLast = index == chartData.length - 1;
                return FlDotCirclePainter(
                  radius: isLast ? 5.r : 3.r,
                  color: isLast ? colors.sellerOrange : colors.tealColor,
                  strokeWidth: isLast ? 2 : 0,
                  strokeColor: Colors.white,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              color: colors.tealColor.withValues(alpha: 0.15),
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final AppColors colors;

  const _PeriodChip({
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: isActive ? colors.tealColor : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isActive ? colors.tealColor : colors.disableGray,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyle.s11_w500(
            color: isActive ? Colors.white : colors.subTextGreyColor,
          ),
        ),
      ),
    );
  }
}
